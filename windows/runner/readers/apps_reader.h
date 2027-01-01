#ifndef RUNNER_READERS_APPS_READER_H_
#define RUNNER_READERS_APPS_READER_H_

#include <windows.h>

#include <condition_variable>
#include <map>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#include "readers/app_registry.h"

struct AppUse {
  int id = 0;
  std::string name;
  double cpu = 0;  // Percent of the whole processor.
  double memory_gb = 0;
};

// Which apps use the most, on its own thread. It runs only while the phone
// shows them.
class AppsReader {
 public:
  explicit AppsReader(AppRegistry& apps) : apps_(apps) {}
  ~AppsReader();

  AppsReader(const AppsReader&) = delete;
  AppsReader& operator=(const AppsReader&) = delete;

  // Posts |message| to |window| whenever Take() has something new.
  void Start(HWND window, UINT message);
  void Stop();

  std::optional<std::vector<AppUse>> Take();

 private:
  struct Process {
    int app = 0;  // 0 when Windows will not say which program it is.
    long long time = 0;
  };

  void Run(HWND window, UINT message);
  std::vector<AppUse> Read();

  AppRegistry& apps_;

  std::thread thread_;
  std::mutex mutex_;
  std::condition_variable wake_;
  bool stopping_ = false;
  std::optional<std::vector<AppUse>> latest_;

  // Used by the reader thread only. A process number is used again after its
  // process ends, so the time it started is part of the key.
  std::map<std::pair<DWORD, long long>, Process> processes_;
  ULONGLONG read_at_ = 0;
};

#endif  // RUNNER_READERS_APPS_READER_H_
