#ifndef RUNNER_READERS_PROCESSES_H_
#define RUNNER_READERS_PROCESSES_H_

#include <windows.h>
#include <winternl.h>

#include <string>
#include <vector>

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

// Calls |use| with every running process that has a name. Returns false when
// Windows will not list them.
template <typename Use>
bool ForEachProcess(Use use) {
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
    return false;
  }
  const BYTE* at = buffer.data();
  while (true) {
    const auto* info = reinterpret_cast<const ProcessInfo*>(at);
    if (info->name.Buffer) {
      use(*info, static_cast<DWORD>(reinterpret_cast<uintptr_t>(info->id)),
          std::wstring(info->name.Buffer,
                       info->name.Length / sizeof(wchar_t)));
    }
    if (info->next == 0) {
      return true;
    }
    at += info->next;
  }
}

#endif  // RUNNER_READERS_PROCESSES_H_
