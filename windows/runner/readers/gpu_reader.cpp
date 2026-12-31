#include "readers/gpu_reader.h"

#include <dxgi.h>
#include <winternl.h>

#include <d3dkmthk.h>
#include <strsafe.h>
#include <wrl/client.h>

#include <algorithm>
#include <map>

namespace {

using Microsoft::WRL::ComPtr;

constexpr double kGb = 1024.0 * 1024.0 * 1024.0;
constexpr UINT kNvidiaVendor = 0x10DE;

template <typename T>
bool QueryAdapter(UINT adapter, KMTQUERYADAPTERINFOTYPE type, T& data) {
  D3DKMT_QUERYADAPTERINFO query = {};
  query.hAdapter = adapter;
  query.Type = type;
  query.pPrivateDriverData = &data;
  query.PrivateDriverDataSize = sizeof(data);
  return ::D3DKMTQueryAdapterInfo(&query) >= 0;
}

// The part of an instance name that tells engines of one card apart.
std::wstring EngineOf(const std::wstring& instance) {
  const size_t start = instance.find(L"_eng_");
  const size_t end = instance.find(L"_engtype_");
  return start == std::wstring::npos ? instance
                                     : instance.substr(start, end - start);
}

}  // namespace

GpuReader::GpuReader() {
  ComPtr<IDXGIFactory1> factory;
  if (FAILED(::CreateDXGIFactory1(IID_PPV_ARGS(&factory)))) {
    return;
  }
  DXGI_ADAPTER_DESC1 best = {};
  ComPtr<IDXGIAdapter1> adapter;
  for (UINT i = 0; factory->EnumAdapters1(i, &adapter) == S_OK; ++i) {
    DXGI_ADAPTER_DESC1 description;
    if (SUCCEEDED(adapter->GetDesc1(&description)) &&
        !(description.Flags & DXGI_ADAPTER_FLAG_SOFTWARE) &&
        (!found_ ||
         description.DedicatedVideoMemory > best.DedicatedVideoMemory)) {
      best = description;
      found_ = true;
    }
  }
  if (!found_) {
    return;
  }
  is_nvidia_ = best.VendorId == kNvidiaVendor;
  memory_total_gb_ = best.DedicatedVideoMemory / kGb;
  wchar_t name[40];
  ::StringCchPrintf(name, ARRAYSIZE(name), L"luid_0x%08X_0x%08X",
                    static_cast<UINT>(best.AdapterLuid.HighPart),
                    static_cast<UINT>(best.AdapterLuid.LowPart));
  luid_name_ = name;

  D3DKMT_OPENADAPTERFROMLUID open = {};
  open.AdapterLuid = best.AdapterLuid;
  if (::D3DKMTOpenAdapterFromLuid(&open) >= 0) {
    adapter_ = open.hAdapter;
  }
  engines_ = counters_.Add(L"\\GPU Engine(*)\\Utilization Percentage");
  memory_ = counters_.Add(L"\\GPU Adapter Memory(*)\\Dedicated Usage");
}

GpuReader::~GpuReader() {
  CloseNvidia();
  if (adapter_) {
    D3DKMT_CLOSEADAPTER close = {adapter_};
    ::D3DKMTCloseAdapter(&close);
  }
}

void GpuReader::Read(PcReadings& readings, bool on_battery) {
  readings.has_gpu = found_;
  if (!found_) {
    return;
  }
  counters_.Collect();
  // Like Task Manager: the load is that of the busiest engine.
  std::map<std::wstring, double> engines;
  for (const auto& [instance, load] : CounterQuery::Values(engines_)) {
    if (instance.find(luid_name_) != std::wstring::npos) {
      engines[EngineOf(instance)] += load;
    }
  }
  if (engines_) {
    double busiest = 0;
    for (const auto& [engine, load] : engines) {
      busiest = (std::max)(busiest, load);
    }
    readings.gpu_load = (std::min)(busiest, 100.0);
  }
  if (memory_total_gb_ > 0) {
    readings.gpu_memory_total_gb = memory_total_gb_;
    for (const auto& [instance, bytes] : CounterQuery::Values(memory_)) {
      if (instance.find(luid_name_) != std::wstring::npos) {
        readings.gpu_memory_used_gb = bytes / kGb;
      }
    }
  }
  ReadSensors(readings);
  // Asking for watts keeps a laptop's graphics card awake, so not on battery.
  if (on_battery) {
    CloseNvidia();
  } else if (is_nvidia_) {
    readings.gpu_power_w = ReadPower();
  }
}

void GpuReader::ReadSensors(PcReadings& readings) {
  if (!adapter_) {
    return;
  }
  D3DKMT_ADAPTER_PERFDATA card = {};
  if (QueryAdapter(adapter_, KMTQAITYPE_ADAPTERPERFDATA, card)) {
    if (card.Temperature > 0) {
      readings.gpu_temp_c = card.Temperature / 10.0;
    }
    if (card.FanRPM > 0) {
      readings.gpu_fan_rpm = card.FanRPM;
    }
  }
  D3DKMT_NODE_PERFDATA engine = {};
  if (QueryAdapter(adapter_, KMTQAITYPE_NODEPERFDATA, engine) &&
      engine.Frequency > 0) {
    readings.gpu_clock_ghz = engine.Frequency / 1e9;
  }
}

std::optional<double> GpuReader::ReadPower() {
  using Init = int (*)();
  using GetHandle = int (*)(unsigned int, void**);
  using GetPower = int (*)(void*, unsigned int*);
  if (nvidia_failed_) {
    return std::nullopt;
  }
  if (!nvidia_) {
    nvidia_ = ::LoadLibraryEx(L"nvml.dll", nullptr,
                              LOAD_LIBRARY_SEARCH_SYSTEM32);
    const auto init = reinterpret_cast<Init>(
        nvidia_ ? ::GetProcAddress(nvidia_, "nvmlInit_v2") : nullptr);
    const auto get_handle = reinterpret_cast<GetHandle>(
        nvidia_ ? ::GetProcAddress(nvidia_, "nvmlDeviceGetHandleByIndex_v2")
                : nullptr);
    if (!init || !get_handle || init() != 0 ||
        get_handle(0, &nvidia_device_) != 0) {
      nvidia_failed_ = true;
      return std::nullopt;
    }
  }
  const auto get_power = reinterpret_cast<GetPower>(
      ::GetProcAddress(nvidia_, "nvmlDeviceGetPowerUsage"));
  unsigned int milliwatts = 0;
  if (!get_power || get_power(nvidia_device_, &milliwatts) != 0) {
    return std::nullopt;
  }
  return milliwatts / 1000.0;
}

void GpuReader::CloseNvidia() {
  if (!nvidia_) {
    return;
  }
  using Shutdown = int (*)();
  if (const auto shutdown = reinterpret_cast<Shutdown>(
          ::GetProcAddress(nvidia_, "nvmlShutdown"))) {
    shutdown();
  }
  ::FreeLibrary(nvidia_);
  nvidia_ = nullptr;
  nvidia_device_ = nullptr;
}
