// These must come before windows.h, which would bring in the old version.
#include <winsock2.h>
#include <ws2tcpip.h>

#include "readers/system_reader.h"

#include <iphlpapi.h>
#include <icmpapi.h>
#include <netioapi.h>
#include <powerbase.h>
#include <winioctl.h>
#include <winternl.h>

#include <algorithm>

#include "readers/text.h"

namespace {

constexpr double kGb = 1024.0 * 1024.0 * 1024.0;
constexpr double kMb = 1024.0 * 1024.0;
constexpr int kSlowEvery = 5;
constexpr size_t kAppCount = 3;
constexpr DWORD kPingTimeout = 300;
constexpr int kMaxDrives = 8;

struct CoreInfo {
  LARGE_INTEGER idle;
  LARGE_INTEGER kernel;  // Includes the idle time.
  LARGE_INTEGER user;
  LARGE_INTEGER reserved[2];
  ULONG interrupts;
};

struct ProcessorPower {
  ULONG number;
  ULONG max_mhz;
  ULONG current_mhz;
  ULONG mhz_limit;
  ULONG max_idle_state;
  ULONG current_idle_state;
};

// The start of SYSTEM_PROCESS_INFORMATION, with the names that the public
// header leaves out.
struct ProcessInfo {
  ULONG next;
  ULONG threads;
  LARGE_INTEGER private_working_set;
  ULONG hard_faults;
  ULONG threads_peak;
  ULONGLONG cycles;
  LARGE_INTEGER created;
  LARGE_INTEGER user;
  LARGE_INTEGER kernel;
  UNICODE_STRING name;
  LONG priority;
  HANDLE id;
};

constexpr auto kCoreInfoClass = static_cast<SYSTEM_INFORMATION_CLASS>(8);

DWORD CoreCount() {
  SYSTEM_INFO info;
  ::GetSystemInfo(&info);
  return info.dwNumberOfProcessors;
}

}  // namespace

SystemReader::SystemReader() {
  performance_ =
      counters_.Add(L"\\Processor Information(_Total)\\% Processor Performance");
  package_power_ = counters_.Add(L"\\Energy Meter(RAPL_Package0_PKG)\\Power");
  free_memory_ = counters_.Add(L"\\Memory\\Free & Zero Page List Bytes");
  disk_read_ = counters_.Add(L"\\PhysicalDisk(_Total)\\Disk Read Bytes/sec");
  disk_write_ = counters_.Add(L"\\PhysicalDisk(_Total)\\Disk Write Bytes/sec");

  std::vector<ProcessorPower> power(CoreCount());
  if (::CallNtPowerInformation(
          ProcessorInformation, nullptr, 0, power.data(),
          static_cast<ULONG>(power.size() * sizeof(ProcessorPower))) == 0) {
    base_clock_ghz_ = power.front().max_mhz / 1000.0;
  }
}

void SystemReader::Read(PcReadings& readings) {
  counters_.Collect();
  ReadProcessor(readings);
  ReadMemory(readings);
  ReadNetwork(readings);
  readings.disk_read_mb_s = CounterQuery::Value(disk_read_);
  readings.disk_write_mb_s = CounterQuery::Value(disk_write_);
  if (readings.disk_read_mb_s) *readings.disk_read_mb_s /= kMb;
  if (readings.disk_write_mb_s) *readings.disk_write_mb_s /= kMb;

  // Spread out, so that no single round takes long.
  switch (round_++ % kSlowEvery) {
    case 0:
      ReadApps();
      ReadDrives();
      break;
    case 1:
      ReadRouterPing();
      break;
    case 2:
      ReadDriveTemperature();
      break;
  }
  readings.apps = apps_;
  readings.drives = drives_;
  readings.disk_temp_c = disk_temp_c_;
  readings.router_ping_ms = router_ping_ms_;
}

void SystemReader::ReadProcessor(PcReadings& readings) {
  std::vector<CoreInfo> info(CoreCount());
  ULONG size = 0;
  if (::NtQuerySystemInformation(
          kCoreInfoClass, info.data(),
          static_cast<ULONG>(info.size() * sizeof(CoreInfo)), &size) < 0) {
    return;
  }
  info.resize(size / sizeof(CoreInfo));
  cores_.resize(info.size());
  long long idle_sum = 0;
  long long total_sum = 0;
  for (size_t i = 0; i < info.size(); ++i) {
    const CoreTimes now = {info[i].idle.QuadPart,
                           info[i].kernel.QuadPart + info[i].user.QuadPart};
    const long long idle = now.idle - cores_[i].idle;
    const long long total = now.total - cores_[i].total;
    cores_[i] = now;
    if (total <= 0) {
      continue;
    }
    idle_sum += idle;
    total_sum += total;
    readings.cpu_busiest_core = (std::max)(
        readings.cpu_busiest_core, 100.0 * (total - idle) / total);
  }
  if (total_sum > 0) {
    readings.cpu_load = 100.0 * (total_sum - idle_sum) / total_sum;
  }
  const auto performance = CounterQuery::Value(performance_);
  if (performance && base_clock_ghz_ > 0) {
    readings.cpu_clock_ghz = base_clock_ghz_ * *performance / 100.0;
  }
  if (const auto milliwatts = CounterQuery::Value(package_power_);
      milliwatts && *milliwatts > 0) {
    readings.cpu_power_w = *milliwatts / 1000.0;
  }
}

void SystemReader::ReadMemory(PcReadings& readings) {
  MEMORYSTATUSEX status = {sizeof(status)};
  if (!::GlobalMemoryStatusEx(&status)) {
    return;
  }
  readings.memory_total_gb = status.ullTotalPhys / kGb;
  const double available = status.ullAvailPhys / kGb;
  readings.memory_used_gb = readings.memory_total_gb - available;
  const double free =
      CounterQuery::Value(free_memory_).value_or(status.ullAvailPhys) / kGb;
  readings.memory_free_gb = (std::min)(free, available);
  readings.memory_cached_gb = available - readings.memory_free_gb;
}

void SystemReader::ReadNetwork(PcReadings& readings) {
  MIB_IF_TABLE2* table = nullptr;
  if (::GetIfTable2(&table) != NO_ERROR) {
    return;
  }
  unsigned long long in = 0;
  unsigned long long out = 0;
  for (ULONG i = 0; i < table->NumEntries; ++i) {
    const MIB_IF_ROW2& row = table->Table[i];
    // Real adapters only. Otherwise a VPN would be counted twice.
    if (row.InterfaceAndOperStatusFlags.HardwareInterface &&
        !row.InterfaceAndOperStatusFlags.FilterInterface &&
        row.OperStatus == IfOperStatusUp) {
      in += row.InOctets;
      out += row.OutOctets;
    }
  }
  ::FreeMibTable(table);
  const unsigned long long now = ::GetTickCount64();
  const double seconds = (now - network_time_) / 1000.0;
  // The totals fall when an adapter disconnects.
  if (network_time_ != 0 && seconds > 0 && in >= bytes_in_ &&
      out >= bytes_out_) {
    readings.down_mbit_s = (in - bytes_in_) * 8 / 1e6 / seconds;
    readings.up_mbit_s = (out - bytes_out_) * 8 / 1e6 / seconds;
  }
  bytes_in_ = in;
  bytes_out_ = out;
  network_time_ = now;
}

void SystemReader::ReadApps() {
  std::vector<BYTE> buffer(512 * 1024);
  ULONG size = 0;
  NTSTATUS status;
  while ((status = ::NtQuerySystemInformation(
              SystemProcessInformation, buffer.data(),
              static_cast<ULONG>(buffer.size()), &size)) ==
         static_cast<NTSTATUS>(0xC0000004L)) {
    buffer.resize(size + 64 * 1024);
  }
  if (status < 0) {
    return;
  }
  struct Total {
    long long bytes = 0;
    DWORD process = 0;
  };
  std::map<std::wstring, Total> totals;
  const BYTE* at = buffer.data();
  while (true) {
    const auto* info = reinterpret_cast<const ProcessInfo*>(at);
    if (info->name.Buffer) {
      Total& total = totals[std::wstring(info->name.Buffer,
                                         info->name.Length / sizeof(wchar_t))];
      total.bytes += info->private_working_set.QuadPart;
      total.process = static_cast<DWORD>(
          reinterpret_cast<uintptr_t>(info->id));
    }
    if (info->next == 0) {
      break;
    }
    at += info->next;
  }
  std::vector<std::pair<std::wstring, Total>> sorted(totals.begin(),
                                                     totals.end());
  std::sort(sorted.begin(), sorted.end(), [](const auto& a, const auto& b) {
    return a.second.bytes > b.second.bytes;
  });
  apps_.clear();
  for (const auto& [file, total] : sorted) {
    if (apps_.size() == kAppCount) {
      break;
    }
    // Parts of Windows itself have no name to show.
    std::string name = AppName(file, total.process);
    if (!name.empty()) {
      apps_.push_back({std::move(name), total.bytes / kGb});
    }
  }
}

std::string SystemReader::AppName(const std::wstring& file, DWORD process) {
  const auto known = app_names_.find(file);
  if (known != app_names_.end()) {
    return known->second;
  }
  std::wstring name;
  if (HANDLE handle = ::OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE,
                                    process)) {
    wchar_t path[MAX_PATH];
    DWORD length = MAX_PATH;
    if (::QueryFullProcessImageName(handle, 0, path, &length)) {
      name = ProductDescription(path);
      if (name.empty()) {
        name = file.substr(0, file.rfind(L'.'));
      }
    }
    ::CloseHandle(handle);
  }
  return app_names_[file] = Utf8FromWide(name);
}

void SystemReader::ReadDrives() {
  drives_.clear();
  const DWORD present = ::GetLogicalDrives();
  for (wchar_t letter = L'A'; letter <= L'Z'; ++letter) {
    if (!(present & (1u << (letter - L'A')))) {
      continue;
    }
    const std::wstring root = {letter, L':', L'\\'};
    ULARGE_INTEGER available, total, free;
    if (::GetDriveType(root.c_str()) != DRIVE_FIXED ||
        !::GetDiskFreeSpaceEx(root.c_str(), &available, &total, &free)) {
      continue;
    }
    wchar_t label[MAX_PATH + 1] = L"";
    ::GetVolumeInformation(root.c_str(), label, ARRAYSIZE(label), nullptr,
                           nullptr, nullptr, nullptr, 0);
    std::wstring name = {letter, L':'};
    if (label[0]) {
      name += L' ';
      name += label;
    }
    drives_.push_back({Utf8FromWide(name),
                       (total.QuadPart - free.QuadPart) / kGb,
                       total.QuadPart / kGb});
  }
}

void SystemReader::ReadDriveTemperature() {
  disk_temp_c_.reset();
  for (int i = 0; i < kMaxDrives; ++i) {
    const std::wstring path = L"\\\\.\\PhysicalDrive" + std::to_wstring(i);
    // No access rights are needed to ask for properties.
    HANDLE drive =
        ::CreateFile(path.c_str(), 0, FILE_SHARE_READ | FILE_SHARE_WRITE,
                     nullptr, OPEN_EXISTING, 0, nullptr);
    if (drive == INVALID_HANDLE_VALUE) {
      continue;
    }
    STORAGE_PROPERTY_QUERY query = {};
    query.PropertyId = StorageDeviceTemperatureProperty;
    query.QueryType = PropertyStandardQuery;
    BYTE buffer[512] = {};
    DWORD size = 0;
    if (::DeviceIoControl(drive, IOCTL_STORAGE_QUERY_PROPERTY, &query,
                          sizeof(query), buffer, sizeof(buffer), &size,
                          nullptr) &&
        size >= sizeof(STORAGE_TEMPERATURE_DATA_DESCRIPTOR)) {
      const auto* data =
          reinterpret_cast<const STORAGE_TEMPERATURE_DATA_DESCRIPTOR*>(buffer);
      if (data->InfoCount > 0 && data->TemperatureInfo[0].Temperature > 0) {
        // With several drives, the hottest one matters.
        disk_temp_c_ = (std::max)(
            disk_temp_c_.value_or(0),
            static_cast<double>(data->TemperatureInfo[0].Temperature));
      }
    }
    ::CloseHandle(drive);
  }
}

void SystemReader::ReadRouterPing() {
  router_ping_ms_.reset();
  MIB_IPFORWARDROW route = {};
  if (::GetBestRoute(0, 0, &route) != NO_ERROR || route.dwForwardNextHop == 0) {
    return;
  }
  HANDLE icmp = ::IcmpCreateFile();
  if (icmp == INVALID_HANDLE_VALUE) {
    return;
  }
  char data[] = "docket";
  BYTE reply[sizeof(ICMP_ECHO_REPLY) + sizeof(data) + 8 + 16];
  if (::IcmpSendEcho(icmp, route.dwForwardNextHop, data, sizeof(data), nullptr,
                     reply, sizeof(reply), kPingTimeout) > 0) {
    const auto* echo = reinterpret_cast<const ICMP_ECHO_REPLY*>(reply);
    if (echo->Status == IP_SUCCESS) {
      router_ping_ms_ = echo->RoundTripTime;
    }
  }
  ::IcmpCloseHandle(icmp);
}
