#ifndef RUNNER_READERS_VOLUME_READER_H_
#define RUNNER_READERS_VOLUME_READER_H_

#include <windows.h>

#include <mmdeviceapi.h>
#include <wrl/client.h>

#include <condition_variable>
#include <map>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

#include "readers/app_registry.h"

// One bar of the mixer: the whole PC, the microphone, or one app.
struct VolumeChannel {
  int id = 0;
  std::string name;  // Empty for the whole PC and the microphone.
  int level = 0;     // 0 to 100.
  bool muted = false;

  bool operator==(const VolumeChannel&) const = default;
};

struct VolumeReading {
  bool available = false;  // False when the PC has no sound output.
  VolumeChannel master;
  std::optional<VolumeChannel> microphone;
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
  // The channels that are not apps. The registry numbers the apps after them.
  static constexpr int kMaster = 0;
  static constexpr int kMicrophone = 1;

  explicit VolumeReader(AppRegistry& apps) : apps_(apps) {}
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
  using Devices = std::vector<Microsoft::WRL::ComPtr<IMMDevice>>;

  void Run(HWND window, UINT message);
  VolumeReading Read(IMMDevice* device, const Devices& microphones);
  void Apply(IMMDevice* device, const Devices& microphones,
             const VolumeChange& change);

  AppRegistry& apps_;

  std::thread thread_;
  std::mutex mutex_;
  std::condition_variable wake_;
  bool stopping_ = false;
  std::vector<VolumeChange> changes_;
  std::optional<VolumeReading> latest_;
};

#endif  // RUNNER_READERS_VOLUME_READER_H_
