#ifndef RUNNER_READERS_VOLUME_READER_H_
#define RUNNER_READERS_VOLUME_READER_H_

#include <windows.h>

#include <mmdeviceapi.h>

#include <condition_variable>
#include <map>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

// One bar of the mixer: the whole PC, or one app.
struct VolumeChannel {
  int id = 0;
  std::string name;  // Empty for the whole PC.
  int level = 0;     // 0 to 100.
  bool muted = false;

  bool operator==(const VolumeChannel&) const = default;
};

struct VolumeReading {
  bool available = false;  // False when the PC has no sound output.
  VolumeChannel master;
  std::vector<VolumeChannel> apps;

  bool operator==(const VolumeReading&) const = default;
};

// What the phone asked for. A new level also unmutes.
struct VolumeChange {
  int channel = 0;
  std::optional<int> level;
  std::optional<bool> muted;
};

// Follows the volume mixer of the default sound output, on its own thread.
// Nothing but levels and mutes is ever changed.
class VolumeReader {
 public:
  // The channel of the whole PC. Apps are numbered from 1.
  static constexpr int kMaster = 0;

  VolumeReader() = default;
  ~VolumeReader();

  VolumeReader(const VolumeReader&) = delete;
  VolumeReader& operator=(const VolumeReader&) = delete;

  // Posts |message| to |window| whenever Take() has something new.
  void Start(HWND window, UINT message);
  void Stop();

  // Ignored while stopped, and for a channel that is not there.
  void Send(const VolumeChange& change);

  std::optional<VolumeReading> Take();

 private:
  void Run(HWND window, UINT message);
  VolumeReading Read(IMMDevice* device);
  void Apply(IMMDevice* device, const VolumeChange& change);
  int IdFor(const std::wstring& app);

  std::thread thread_;
  std::mutex mutex_;
  std::condition_variable wake_;
  bool stopping_ = false;
  std::vector<VolumeChange> changes_;
  std::optional<VolumeReading> latest_;

  // Used by the reader thread only. An app keeps its number for as long as
  // Docket runs, so a late command cannot reach another one.
  std::map<std::wstring, int> ids_;
  std::map<std::wstring, std::string> names_;
};

#endif  // RUNNER_READERS_VOLUME_READER_H_
