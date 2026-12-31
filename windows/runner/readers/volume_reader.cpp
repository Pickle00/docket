#include "readers/volume_reader.h"

#include <audiopolicy.h>
#include <endpointvolume.h>
#include <wrl/client.h>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstring>

#include "readers/text.h"

namespace {

using Microsoft::WRL::ComPtr;
using Clock = std::chrono::steady_clock;

constexpr std::chrono::milliseconds kInterval{1000};
// A bar being dragged must not flood the phone with readings.
constexpr std::chrono::milliseconds kMinGap{250};
constexpr size_t kMaxApps = 32;
// Not a possible file path, so no program can be taken for it.
constexpr wchar_t kSystemSounds[] = L"*system";

int Percent(float scalar) {
  return std::clamp(static_cast<int>(std::lround(scalar * 100)), 0, 100);
}

template <typename T>
ComPtr<T> Activate(IMMDevice* device) {
  ComPtr<T> result;
  if (device) {
    device->Activate(__uuidof(T), CLSCTX_ALL, nullptr,
                     reinterpret_cast<void**>(result.GetAddressOf()));
  }
  return result;
}

// The path of a program, or nothing when Windows will not say.
std::wstring ProgramPath(DWORD process) {
  std::wstring path;
  if (HANDLE handle = ::OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE,
                                    process)) {
    wchar_t buffer[MAX_PATH];
    DWORD length = ARRAYSIZE(buffer);
    if (::QueryFullProcessImageName(handle, 0, buffer, &length)) {
      path.assign(buffer, length);
    }
    ::CloseHandle(handle);
  }
  return path;
}

std::string AppName(const std::wstring& app) {
  if (app == kSystemSounds) {
    return "System sounds";
  }
  const std::wstring description = ProductDescription(app.c_str());
  if (!description.empty()) {
    return Utf8FromWide(description);
  }
  // The file name without its folder and ending.
  const size_t start = app.find_last_of(L'\\') + 1;
  const size_t end = app.find_last_of(L'.');
  return Utf8FromWide(std::wstring_view(app).substr(
      start, end == std::wstring::npos || end < start ? end : end - start));
}

// Calls |use| with every sound an app can make and the app it belongs to.
template <typename Use>
void ForEachSound(IMMDevice* device, Use use) {
  const auto manager = Activate<IAudioSessionManager2>(device);
  ComPtr<IAudioSessionEnumerator> sessions;
  int count = 0;
  if (!manager || FAILED(manager->GetSessionEnumerator(&sessions)) ||
      FAILED(sessions->GetCount(&count))) {
    return;
  }
  for (int i = 0; i < count; ++i) {
    ComPtr<IAudioSessionControl> session;
    ComPtr<IAudioSessionControl2> details;
    ComPtr<ISimpleAudioVolume> volume;
    AudioSessionState state;
    if (FAILED(sessions->GetSession(i, &session)) ||
        FAILED(session.As(&details)) || FAILED(session.As(&volume)) ||
        FAILED(session->GetState(&state)) ||
        state == AudioSessionStateExpired) {
      continue;
    }
    std::wstring app;
    DWORD process = 0;
    if (details->IsSystemSoundsSession() == S_OK) {
      app = kSystemSounds;
    } else if (SUCCEEDED(details->GetProcessId(&process))) {
      app = ProgramPath(process);
    }
    if (!app.empty()) {
      use(app, volume.Get());
    }
  }
}

}  // namespace

VolumeReader::~VolumeReader() { Stop(); }

void VolumeReader::Start(HWND window, UINT message) {
  Stop();
  stopping_ = false;
  thread_ = std::thread([this, window, message] {
    if (SUCCEEDED(::CoInitializeEx(nullptr, COINIT_MULTITHREADED))) {
      Run(window, message);
      ::CoUninitialize();
    }
  });
}

void VolumeReader::Stop() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
  }
  wake_.notify_all();
  if (thread_.joinable()) {
    thread_.join();
  }
  changes_.clear();
  latest_.reset();
}

void VolumeReader::Send(const VolumeChange& change) {
  if (!thread_.joinable()) {
    return;
  }
  {
    std::lock_guard<std::mutex> lock(mutex_);
    changes_.push_back(change);
  }
  wake_.notify_all();
}

std::optional<VolumeReading> VolumeReader::Take() {
  std::lock_guard<std::mutex> lock(mutex_);
  std::optional<VolumeReading> reading = std::move(latest_);
  latest_.reset();
  return reading;
}

int VolumeReader::IdFor(const std::wstring& app) {
  return ids_.try_emplace(app, static_cast<int>(ids_.size()) + 1)
      .first->second;
}

VolumeReading VolumeReader::Read(IMMDevice* device) {
  VolumeReading reading;
  const auto master = Activate<IAudioEndpointVolume>(device);
  float level = 0;
  BOOL muted = FALSE;
  if (!master || FAILED(master->GetMasterVolumeLevelScalar(&level)) ||
      FAILED(master->GetMute(&muted))) {
    return reading;
  }
  reading.available = true;
  reading.master = {kMaster, {}, Percent(level), muted != FALSE};

  std::map<std::wstring, VolumeChannel> apps;
  ForEachSound(device, [this, &apps](const std::wstring& app,
                                     ISimpleAudioVolume* sound) {
    float sound_level = 0;
    BOOL sound_muted = FALSE;
    if (FAILED(sound->GetMasterVolume(&sound_level)) ||
        FAILED(sound->GetMute(&sound_muted))) {
      return;
    }
    const auto [entry, added] = apps.try_emplace(app);
    VolumeChannel& channel = entry->second;
    if (added) {
      auto name = names_.find(app);
      if (name == names_.end()) {
        name = names_.emplace(app, AppName(app)).first;
      }
      channel = {IdFor(app), name->second, 0, true};
    }
    // An app with several sounds shows the loudest, and is muted when all are.
    channel.level = std::max(channel.level, Percent(sound_level));
    channel.muted = channel.muted && sound_muted != FALSE;
  });
  for (auto& [app, channel] : apps) {
    reading.apps.push_back(std::move(channel));
  }
  // By name, so the bars stay where they are. System sounds come last.
  const auto system = ids_.find(kSystemSounds);
  const int last = system == ids_.end() ? -1 : system->second;
  std::sort(reading.apps.begin(), reading.apps.end(),
            [last](const VolumeChannel& a, const VolumeChannel& b) {
              if ((a.id == last) != (b.id == last)) {
                return b.id == last;
              }
              const int order = ::_stricmp(a.name.c_str(), b.name.c_str());
              return order != 0 ? order < 0 : a.id < b.id;
            });
  if (reading.apps.size() > kMaxApps) {
    reading.apps.resize(kMaxApps);
  }
  return reading;
}

void VolumeReader::Apply(IMMDevice* device, const VolumeChange& change) {
  const float level = std::clamp(change.level.value_or(0), 0, 100) / 100.0f;
  if (change.channel == kMaster) {
    const auto master = Activate<IAudioEndpointVolume>(device);
    if (!master) {
      return;
    }
    if (change.level) {
      master->SetMasterVolumeLevelScalar(level, nullptr);
      master->SetMute(FALSE, nullptr);
    }
    if (change.muted) {
      master->SetMute(*change.muted, nullptr);
    }
    return;
  }
  ForEachSound(device, [this, &change, level](const std::wstring& app,
                                              ISimpleAudioVolume* sound) {
    const auto id = ids_.find(app);
    if (id == ids_.end() || id->second != change.channel) {
      return;
    }
    if (change.level) {
      sound->SetMasterVolume(level, nullptr);
      sound->SetMute(FALSE, nullptr);
    }
    if (change.muted) {
      sound->SetMute(*change.muted, nullptr);
    }
  });
}

void VolumeReader::Run(HWND window, UINT message) {
  ComPtr<IMMDeviceEnumerator> devices;
  if (FAILED(::CoCreateInstance(__uuidof(MMDeviceEnumerator), nullptr,
                                CLSCTX_ALL, IID_PPV_ARGS(&devices)))) {
    return;
  }
  std::optional<VolumeReading> published;
  Clock::time_point read_at{};
  Clock::time_point due = Clock::now();
  while (true) {
    std::vector<VolumeChange> changes;
    {
      std::unique_lock<std::mutex> lock(mutex_);
      wake_.wait_until(lock, due,
                       [this] { return stopping_ || !changes_.empty(); });
      if (stopping_) {
        return;
      }
      changes.swap(changes_);
    }
    // Asked for each time, because the user can switch to other speakers.
    ComPtr<IMMDevice> device;
    devices->GetDefaultAudioEndpoint(eRender, eMultimedia, &device);
    for (const VolumeChange& change : changes) {
      Apply(device.Get(), change);
    }
    const auto now = Clock::now();
    if (now < read_at + kMinGap) {
      due = read_at + kMinGap;
      continue;
    }
    read_at = now;
    due = now + kInterval;
    VolumeReading reading = Read(device.Get());
    if (published == reading) {
      continue;
    }
    published = reading;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      latest_ = std::move(reading);
    }
    ::PostMessage(window, message, 0, 0);
  }
}
