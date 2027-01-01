#include "readers/volume_reader.h"

#include <audiopolicy.h>
#include <endpointvolume.h>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstring>
#include <map>

namespace {

using Microsoft::WRL::ComPtr;
using Clock = std::chrono::steady_clock;

constexpr std::chrono::milliseconds kInterval{1000};
// A bar being dragged must not flood the phone with readings.
constexpr std::chrono::milliseconds kMinGap{250};
constexpr size_t kMaxApps = 32;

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
      app = AppRegistry::kSystemSounds;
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

VolumeReading VolumeReader::Read(IMMDevice* device,
                                 const Devices& microphones) {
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

  // Muted only when every microphone is, so it never claims too much.
  for (const auto& microphone : microphones) {
    const auto input = Activate<IAudioEndpointVolume>(microphone.Get());
    float input_level = 0;
    BOOL input_muted = FALSE;
    if (!input || FAILED(input->GetMasterVolumeLevelScalar(&input_level)) ||
        FAILED(input->GetMute(&input_muted))) {
      continue;
    }
    if (!reading.microphone) {
      reading.microphone = {kMicrophone, {}, Percent(input_level), true};
    }
    reading.microphone->muted =
        reading.microphone->muted && input_muted != FALSE;
  }

  int system = -1;
  std::map<std::wstring, VolumeChannel> apps;
  ForEachSound(device, [this, &apps, &system](const std::wstring& app,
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
      const int id = apps_.Register(app);
      apps_.LoadIcon(id);
      channel = {id, apps_.Name(id), 0, true};
      if (app == AppRegistry::kSystemSounds) {
        system = id;
      }
    }
    // An app with several sounds shows the loudest, and is muted when all are.
    channel.level = std::max(channel.level, Percent(sound_level));
    channel.muted = channel.muted && sound_muted != FALSE;
  });
  for (auto& [app, channel] : apps) {
    reading.apps.push_back(std::move(channel));
  }
  // By name, so the bars stay where they are. System sounds come last.
  std::sort(reading.apps.begin(), reading.apps.end(),
            [system](const VolumeChannel& a, const VolumeChannel& b) {
              if ((a.id == system) != (b.id == system)) {
                return b.id == system;
              }
              const int order = ::_stricmp(a.name.c_str(), b.name.c_str());
              return order != 0 ? order < 0 : a.id < b.id;
            });
  if (reading.apps.size() > kMaxApps) {
    reading.apps.resize(kMaxApps);
  }
  return reading;
}

void VolumeReader::Apply(IMMDevice* device, const Devices& microphones,
                         const VolumeChange& change) {
  const float level = std::clamp(change.level.value_or(0), 0, 100) / 100.0f;
  const auto set = [&change, level](IMMDevice* target) {
    const auto volume = Activate<IAudioEndpointVolume>(target);
    if (!volume) {
      return;
    }
    if (change.level) {
      volume->SetMasterVolumeLevelScalar(level, nullptr);
      volume->SetMute(FALSE, nullptr);
    }
    if (change.muted) {
      volume->SetMute(*change.muted, nullptr);
    }
  };
  if (change.channel == kMaster) {
    set(device);
    return;
  }
  if (change.channel == kMicrophone) {
    for (const auto& microphone : microphones) {
      set(microphone.Get());
    }
    return;
  }
  ForEachSound(device, [this, &change, level](const std::wstring& app,
                                              ISimpleAudioVolume* sound) {
    if (apps_.Register(app) != change.channel) {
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
    // Calls may use another microphone than everything else. Both are muted,
    // or the one in use could stay open.
    Devices microphones;
    std::wstring first;
    for (const ERole role : {eCommunications, eConsole}) {
      ComPtr<IMMDevice> microphone;
      LPWSTR id = nullptr;
      if (FAILED(devices->GetDefaultAudioEndpoint(eCapture, role,
                                                  &microphone)) ||
          FAILED(microphone->GetId(&id))) {
        continue;
      }
      if (first != id) {
        first = id;
        microphones.push_back(microphone);
      }
      ::CoTaskMemFree(id);
    }
    for (const VolumeChange& change : changes) {
      Apply(device.Get(), microphones, change);
    }
    const auto now = Clock::now();
    if (now < read_at + kMinGap) {
      due = read_at + kMinGap;
      continue;
    }
    read_at = now;
    due = now + kInterval;
    VolumeReading reading = Read(device.Get(), microphones);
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
