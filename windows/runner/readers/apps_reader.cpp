#include "readers/apps_reader.h"

#include <algorithm>
#include <chrono>
#include <set>

#include "readers/processes.h"

namespace {

constexpr double kGb = 1024.0 * 1024.0 * 1024.0;
// The phone shows one app large and four in a list.
constexpr size_t kShown = 5;
// A first figure soon, and then at an easy pace.
constexpr std::chrono::milliseconds kFirst{500};
constexpr std::chrono::milliseconds kInterval{2000};

// The apps with the most of |measure|.
template <typename Measure>
void AddTop(std::vector<AppUse>& apps, std::set<int>& top, Measure measure) {
  std::sort(apps.begin(), apps.end(),
            [&measure](const AppUse& a, const AppUse& b) {
              return measure(a) > measure(b);
            });
  for (size_t i = 0; i < apps.size() && i < kShown; ++i) {
    top.insert(apps[i].id);
  }
}

}  // namespace

AppsReader::~AppsReader() { Stop(); }

void AppsReader::Start(HWND window, UINT message) {
  Stop();
  stopping_ = false;
  thread_ = std::thread([this, window, message] {
    // The shell, which draws the icons, wants a single-threaded apartment.
    if (SUCCEEDED(::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED))) {
      Run(window, message);
      ::CoUninitialize();
    }
  });
}

void AppsReader::Stop() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
  }
  wake_.notify_all();
  if (thread_.joinable()) {
    thread_.join();
  }
  latest_.reset();
  processes_.clear();
  read_at_ = 0;
}

std::optional<std::vector<AppUse>> AppsReader::Take() {
  std::lock_guard<std::mutex> lock(mutex_);
  std::optional<std::vector<AppUse>> apps = std::move(latest_);
  latest_.reset();
  return apps;
}

std::vector<AppUse> AppsReader::Read() {
  const ULONGLONG now = ::GetTickCount64();
  // Processor time is counted in steps of 100 ns.
  const double passed = read_at_ == 0 ? 0 : (now - read_at_) * 10000.0;
  read_at_ = now;
  SYSTEM_INFO system;
  ::GetSystemInfo(&system);
  const double available = passed * system.dwNumberOfProcessors;

  std::map<std::pair<DWORD, long long>, Process> seen;
  std::map<int, AppUse> totals;
  ForEachProcess([&](const ProcessInfo& info, DWORD id, const std::wstring&) {
    const std::pair<DWORD, long long> key{id, info.created.QuadPart};
    const auto before = processes_.find(key);
    Process process;
    if (before != processes_.end()) {
      process.app = before->second.app;
    } else if (const std::wstring path = ProgramPath(id); !path.empty()) {
      process.app = apps_.Register(path);
    }
    process.time = info.user.QuadPart + info.kernel.QuadPart;
    seen[key] = process;
    if (process.app == 0) {
      return;
    }
    AppUse& total = totals[process.app];
    total.id = process.app;
    total.memory_gb += info.private_working_set.QuadPart / kGb;
    if (before != processes_.end() && available > 0) {
      total.cpu +=
          (process.time - before->second.time) * 100.0 / available;
    }
  });
  processes_ = std::move(seen);

  std::vector<AppUse> apps;
  for (const auto& [id, total] : totals) {
    apps.push_back(total);
  }
  std::set<int> top;
  AddTop(apps, top, [](const AppUse& app) { return app.memory_gb; });
  AddTop(apps, top, [](const AppUse& app) { return app.cpu; });
  std::vector<AppUse> shown;
  for (AppUse& app : apps) {
    if (top.count(app.id)) {
      app.cpu = std::clamp(app.cpu, 0.0, 100.0);
      app.name = apps_.Name(app.id);
      apps_.LoadIcon(app.id);
      shown.push_back(std::move(app));
    }
  }
  return shown;
}

void AppsReader::Run(HWND window, UINT message) {
  // The processor's share is a difference, so the first round only takes note.
  Read();
  auto wait = kFirst;
  while (true) {
    {
      std::unique_lock<std::mutex> lock(mutex_);
      if (wake_.wait_for(lock, wait, [this] { return stopping_; })) {
        return;
      }
    }
    wait = kInterval;
    std::vector<AppUse> apps = Read();
    {
      std::lock_guard<std::mutex> lock(mutex_);
      latest_ = std::move(apps);
    }
    ::PostMessage(window, message, 0, 0);
  }
}
