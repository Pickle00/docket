#include "readers/pc_monitor.h"

#include <chrono>

#include "readers/gpu_reader.h"
#include "readers/system_reader.h"

namespace {

using std::chrono::milliseconds;

constexpr milliseconds kFirstReading{300};
constexpr milliseconds kInterval{1000};
constexpr milliseconds kIntervalOnBattery{5000};

bool OnBattery() {
  SYSTEM_POWER_STATUS status;
  return ::GetSystemPowerStatus(&status) && status.ACLineStatus == 0;
}

}  // namespace

PcMonitor::~PcMonitor() { Stop(); }

void PcMonitor::Start(HWND window, UINT message) {
  Stop();
  stopping_ = false;
  thread_ = std::thread([this, window, message] { Run(window, message); });
}

void PcMonitor::Stop() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
  }
  wake_.notify_all();
  if (thread_.joinable()) {
    thread_.join();
  }
  latest_.reset();
}

std::optional<PcReadings> PcMonitor::Take() {
  std::lock_guard<std::mutex> lock(mutex_);
  std::optional<PcReadings> readings = std::move(latest_);
  latest_.reset();
  return readings;
}

void PcMonitor::Run(HWND window, UINT message) {
  ::SetThreadPriority(::GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);
  // Most readings are the difference between two moments, so the first round
  // only sets the starting point.
  SystemReader system;
  GpuReader gpu;
  PcReadings ignored;
  system.Read(ignored);
  gpu.Read(ignored, OnBattery());

  milliseconds wait = kFirstReading;
  while (true) {
    {
      std::unique_lock<std::mutex> lock(mutex_);
      if (wake_.wait_for(lock, wait, [this] { return stopping_; })) {
        return;
      }
    }
    const bool on_battery = OnBattery();
    PcReadings readings;
    system.Read(readings);
    gpu.Read(readings, on_battery);
    {
      std::lock_guard<std::mutex> lock(mutex_);
      latest_ = std::move(readings);
    }
    ::PostMessage(window, message, 0, 0);
    wait = on_battery ? kIntervalOnBattery : kInterval;
  }
}
