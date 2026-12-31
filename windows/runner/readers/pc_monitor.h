#ifndef RUNNER_READERS_PC_MONITOR_H_
#define RUNNER_READERS_PC_MONITOR_H_

#include <windows.h>

#include <condition_variable>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

// One round of readings. An empty value means Windows does not offer it.
struct PcReadings {
  struct App {
    std::string name;
    double used_gb = 0;
  };
  struct Drive {
    std::string name;
    double used_gb = 0;
    double total_gb = 0;
  };

  double cpu_load = 0;
  double cpu_busiest_core = 0;
  std::optional<double> cpu_clock_ghz;
  std::optional<double> cpu_power_w;

  bool has_gpu = false;
  std::optional<double> gpu_load;
  std::optional<double> gpu_temp_c;
  std::optional<double> gpu_clock_ghz;
  std::optional<double> gpu_power_w;
  std::optional<double> gpu_fan_rpm;
  std::optional<double> gpu_memory_used_gb;
  std::optional<double> gpu_memory_total_gb;

  double memory_used_gb = 0;
  double memory_cached_gb = 0;
  double memory_free_gb = 0;
  double memory_total_gb = 0;
  std::vector<App> apps;

  std::vector<Drive> drives;
  std::optional<double> disk_read_mb_s;
  std::optional<double> disk_write_mb_s;
  std::optional<double> disk_temp_c;

  double down_mbit_s = 0;
  double up_mbit_s = 0;
  std::optional<double> router_ping_ms;
};

// Reads the PC's usage once a second on its own thread, or every five seconds
// on battery power. Between Stop() and Start() it reads nothing at all.
class PcMonitor {
 public:
  PcMonitor() = default;
  ~PcMonitor();

  PcMonitor(const PcMonitor&) = delete;
  PcMonitor& operator=(const PcMonitor&) = delete;

  // Posts |message| to |window| whenever Take() has something new.
  void Start(HWND window, UINT message);
  void Stop();

  std::optional<PcReadings> Take();

 private:
  void Run(HWND window, UINT message);

  std::thread thread_;
  std::mutex mutex_;
  std::condition_variable wake_;
  bool stopping_ = false;
  std::optional<PcReadings> latest_;
};

#endif  // RUNNER_READERS_PC_MONITOR_H_
