#ifndef RUNNER_READERS_GPU_READER_H_
#define RUNNER_READERS_GPU_READER_H_

#include <windows.h>

#include <optional>
#include <string>

#include "readers/counter_query.h"
#include "readers/pc_monitor.h"

// Reads the graphics card with the most memory of its own.
class GpuReader {
 public:
  GpuReader();
  ~GpuReader();

  GpuReader(const GpuReader&) = delete;
  GpuReader& operator=(const GpuReader&) = delete;

  void Read(PcReadings& readings, bool on_battery);

 private:
  void ReadSensors(PcReadings& readings);
  std::optional<double> ReadPower();
  void CloseNvidia();

  bool found_ = false;
  bool is_nvidia_ = false;
  std::wstring luid_name_;
  double memory_total_gb_ = 0;
  UINT adapter_ = 0;

  CounterQuery counters_;
  PDH_HCOUNTER engines_ = nullptr;
  PDH_HCOUNTER memory_ = nullptr;

  // NVIDIA's own library, the only source of the power in watts.
  HMODULE nvidia_ = nullptr;
  void* nvidia_device_ = nullptr;
  bool nvidia_failed_ = false;
};

#endif  // RUNNER_READERS_GPU_READER_H_
