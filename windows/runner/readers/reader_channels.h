#ifndef RUNNER_READERS_READER_CHANNELS_H_
#define RUNNER_READERS_READER_CHANNELS_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/event_channel.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <memory>
#include <vector>

#include "readers/app_registry.h"
#include "readers/apps_reader.h"
#include "readers/pc_monitor.h"
#include "readers/spotify_reader.h"
#include "readers/volume_reader.h"

// Connects the readers to Dart. A reader runs only while Dart listens to it.
class ReaderChannels {
 public:
  // The readers wake up |window| with messages meant for HandleMessage().
  ReaderChannels(flutter::BinaryMessenger* messenger, HWND window);
  ~ReaderChannels();

  ReaderChannels(const ReaderChannels&) = delete;
  ReaderChannels& operator=(const ReaderChannels&) = delete;

  // Returns true when the message was one of these.
  bool HandleMessage(UINT message);

 private:
  using Channel = flutter::EventChannel<flutter::EncodableValue>;
  using Sink = flutter::EventSink<flutter::EncodableValue>;

  std::unique_ptr<Channel> resources_channel_;
  std::unique_ptr<Channel> spotify_channel_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>>
      control_channel_;
  std::unique_ptr<Channel> volume_channel_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>>
      volume_control_channel_;
  std::unique_ptr<Sink> resources_sink_;
  std::unique_ptr<Sink> spotify_sink_;
  std::unique_ptr<Sink> volume_sink_;
  std::unique_ptr<Channel> apps_channel_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>>
      icon_channel_;
  std::unique_ptr<Sink> apps_sink_;

  // Before the readers that number and draw the apps.
  AppRegistry registry_;

  PcMonitor monitor_;
  SpotifyReader spotify_;
  VolumeReader volume_{registry_};
  AppsReader apps_{registry_};

  // A cover is large, so it is only passed on when it is a new one.
  std::vector<uint8_t> sent_cover_;
};

#endif  // RUNNER_READERS_READER_CHANNELS_H_
