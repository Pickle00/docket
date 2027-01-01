#ifndef RUNNER_READERS_APP_REGISTRY_H_
#define RUNNER_READERS_APP_REGISTRY_H_

#include <windows.h>

#include <cstdint>
#include <map>
#include <mutex>
#include <optional>
#include <string>
#include <vector>

// The path of a program, or nothing when Windows will not say.
std::wstring ProgramPath(DWORD process);

// Numbers each program once, so that the mixer, the top apps, and their icons
// agree, and no path ever has to leave this process. Used from several threads.
class AppRegistry {
 public:
  // Below this are the mixer's own channels: the whole PC and the microphone.
  static constexpr int kFirstId = 2;
  // Not a possible file path, so no program can be taken for it.
  static constexpr wchar_t kSystemSounds[] = L"*system";

  // The number of the program at |path|. It stays the same while Docket runs.
  int Register(const std::wstring& path);

  std::string Name(int id);

  // Draws the icon of |id| the first time. That takes a while and needs COM, so
  // it is for the readers' threads.
  void LoadIcon(int id);

  // A PNG, or nothing while it is not loaded or when there is none.
  std::vector<uint8_t> Icon(int id);

 private:
  struct App {
    std::wstring path;
    std::string name;
    std::optional<std::vector<uint8_t>> icon;
  };

  // Null for a number that was never given out. Call with |mutex_| held.
  App* Find(int id);

  std::mutex mutex_;
  std::map<std::wstring, int> ids_;
  std::vector<App> apps_;
};

#endif  // RUNNER_READERS_APP_REGISTRY_H_
