#ifndef RUNNER_READERS_SYSTEM_READER_H_
#define RUNNER_READERS_SYSTEM_READER_H_

#include <windows.h>

#include <map>
#include <optional>
#include <string>
#include <vector>

#include "readers/counter_query.h"
#include "readers/pc_monitor.h"

// Reads the processor, memory, drives, and network.
class SystemReader {
 public:
  SystemReader();

  void Read(PcReadings& readings);

 private:
  struct CoreTimes {
    long long idle = 0;
    long long total = 0;
  };

  void ReadProcessor(PcReadings& readings);
  void ReadMemory(PcReadings& readings);
  void ReadNetwork(PcReadings& readings);

  // Things that change slowly and take longer to read.
  void ReadApps();
  void ReadDrives();
  void ReadDriveTemperature();
  void ReadRouterPing();
  std::string AppName(const std::wstring& file, DWORD process);

  int round_ = 0;
  std::vector<CoreTimes> cores_;
  double base_clock_ghz_ = 0;

  CounterQuery counters_;
  PDH_HCOUNTER performance_ = nullptr;
  PDH_HCOUNTER package_power_ = nullptr;
  PDH_HCOUNTER free_memory_ = nullptr;
  PDH_HCOUNTER disk_read_ = nullptr;
  PDH_HCOUNTER disk_write_ = nullptr;

  unsigned long long bytes_in_ = 0;
  unsigned long long bytes_out_ = 0;
  unsigned long long network_time_ = 0;

  std::map<std::wstring, std::string> app_names_;
  std::vector<PcReadings::App> apps_;
  std::vector<PcReadings::Drive> drives_;
  std::optional<double> disk_temp_c_;
  std::optional<double> router_ping_ms_;
};

#endif  // RUNNER_READERS_SYSTEM_READER_H_
