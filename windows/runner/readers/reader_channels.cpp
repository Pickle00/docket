#include "readers/reader_channels.h"

#include <flutter/event_stream_handler_functions.h>
#include <flutter/standard_method_codec.h>

#include <map>
#include <optional>
#include <string>
#include <utility>

namespace {

using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;

constexpr UINT kResourcesReady = WM_APP + 40;
constexpr UINT kSongReady = WM_APP + 41;

EncodableValue Number(const std::optional<double>& value) {
  return value ? EncodableValue(*value) : EncodableValue();
}

// The names match lib/models/resources_model.dart.
EncodableValue Encode(const PcReadings& pc) {
  EncodableList apps;
  for (const auto& app : pc.apps) {
    apps.push_back(EncodableMap{{"name", app.name}, {"usedGb", app.used_gb}});
  }
  EncodableList drives;
  for (const auto& drive : pc.drives) {
    drives.push_back(EncodableMap{{"name", drive.name},
                                  {"usedGb", drive.used_gb},
                                  {"totalGb", drive.total_gb}});
  }
  EncodableMap readings{
      {"cpu", EncodableMap{{"load", pc.cpu_load},
                           {"busiestCore", pc.cpu_busiest_core},
                           {"clockGhz", Number(pc.cpu_clock_ghz)},
                           {"powerW", Number(pc.cpu_power_w)}}},
      {"memory", EncodableMap{{"usedGb", pc.memory_used_gb},
                              {"cachedGb", pc.memory_cached_gb},
                              {"freeGb", pc.memory_free_gb},
                              {"totalGb", pc.memory_total_gb},
                              {"apps", apps}}},
      {"disk", EncodableMap{{"drives", drives},
                            {"readMbS", Number(pc.disk_read_mb_s)},
                            {"writeMbS", Number(pc.disk_write_mb_s)},
                            {"tempC", Number(pc.disk_temp_c)}}},
      {"network", EncodableMap{{"downMbitS", pc.down_mbit_s},
                               {"upMbitS", pc.up_mbit_s},
                               {"pingMs", Number(pc.router_ping_ms)}}},
  };
  if (pc.has_gpu) {
    readings[EncodableValue("gpu")] =
        EncodableMap{{"load", Number(pc.gpu_load)},
                     {"tempC", Number(pc.gpu_temp_c)},
                     {"clockGhz", Number(pc.gpu_clock_ghz)},
                     {"powerW", Number(pc.gpu_power_w)},
                     {"fanRpm", Number(pc.gpu_fan_rpm)},
                     {"memoryUsedGb", Number(pc.gpu_memory_used_gb)},
                     {"memoryTotalGb", Number(pc.gpu_memory_total_gb)}};
  }
  return readings;
}

std::unique_ptr<flutter::StreamHandler<EncodableValue>> MakeHandler(
    std::unique_ptr<flutter::EventSink<EncodableValue>>& sink,
    std::function<void()> start, std::function<void()> stop) {
  return std::make_unique<flutter::StreamHandlerFunctions<EncodableValue>>(
      [&sink, start](const EncodableValue*,
                     std::unique_ptr<flutter::EventSink<EncodableValue>> events)
          -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        sink = std::move(events);
        start();
        return nullptr;
      },
      [&sink, stop](const EncodableValue*)
          -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        stop();
        sink = nullptr;
        return nullptr;
      });
}

}  // namespace

ReaderChannels::ReaderChannels(flutter::BinaryMessenger* messenger,
                               HWND window) {
  const auto* codec = &flutter::StandardMethodCodec::GetInstance();
  resources_channel_ =
      std::make_unique<Channel>(messenger, "docket/resources", codec);
  resources_channel_->SetStreamHandler(MakeHandler(
      resources_sink_,
      [this, window] { monitor_.Start(window, kResourcesReady); },
      [this] { monitor_.Stop(); }));

  spotify_channel_ =
      std::make_unique<Channel>(messenger, "docket/spotify", codec);
  spotify_channel_->SetStreamHandler(MakeHandler(
      spotify_sink_,
      [this, window] {
        sent_cover_.clear();
        spotify_.Start(window, kSongReady);
      },
      [this] { spotify_.Stop(); }));

  control_channel_ = std::make_unique<flutter::MethodChannel<EncodableValue>>(
      messenger, "docket/spotify_control", codec);
  control_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<EncodableValue>> result) {
        static const std::map<std::string, SpotifyReader::Command> kCommands = {
            {"previous", SpotifyReader::Command::kPrevious},
            {"playPause", SpotifyReader::Command::kPlayPause},
            {"next", SpotifyReader::Command::kNext},
        };
        const auto command = kCommands.find(call.method_name());
        if (command == kCommands.end()) {
          result->NotImplemented();
          return;
        }
        spotify_.Send(command->second);
        result->Success();
      });
}

ReaderChannels::~ReaderChannels() {
  monitor_.Stop();
  spotify_.Stop();
}

bool ReaderChannels::HandleMessage(UINT message) {
  if (message == kResourcesReady) {
    if (const auto readings = monitor_.Take(); readings && resources_sink_) {
      resources_sink_->Success(Encode(*readings));
    }
    return true;
  }
  if (message != kSongReady) {
    return false;
  }
  auto song = spotify_.Take();
  if (!song || !spotify_sink_) {
    return true;
  }
  EncodableMap reading{{"title", song->title},
                       {"artist", song->artist},
                       {"album", song->album},
                       {"durationMs", song->duration_ms},
                       {"positionMs", song->position_ms},
                       {"playing", song->playing}};
  if (song->cover != sent_cover_) {
    sent_cover_ = std::move(song->cover);
    reading[EncodableValue("cover")] = sent_cover_;
  }
  spotify_sink_->Success(EncodableValue(std::move(reading)));
  return true;
}
