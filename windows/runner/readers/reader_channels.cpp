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
constexpr UINT kVolumeReady = WM_APP + 42;
constexpr UINT kAppsReady = WM_APP + 43;

EncodableValue Number(const std::optional<double>& value) {
  return value ? EncodableValue(*value) : EncodableValue();
}

// The names match lib/models/resources_model/resources_model.dart.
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

// The names match lib/models/volume_model/volume_model.dart.
EncodableValue Encode(const VolumeChannel& channel) {
  return EncodableMap{{"id", channel.id},
                      {"name", channel.name},
                      {"level", channel.level},
                      {"muted", channel.muted}};
}

// Null when the PC has no sound output.
EncodableValue Encode(const VolumeReading& volume) {
  if (!volume.available) {
    return EncodableValue();
  }
  EncodableList apps;
  for (const auto& app : volume.apps) {
    apps.push_back(Encode(app));
  }
  EncodableMap mixer{{"master", Encode(volume.master)}, {"apps", apps}};
  if (volume.microphone) {
    mixer[EncodableValue("microphone")] = Encode(*volume.microphone);
  }
  return mixer;
}

// The names match lib/models/app_model/app_model.dart.
EncodableValue Encode(const std::vector<AppUse>& apps) {
  EncodableList list;
  for (const auto& app : apps) {
    list.push_back(EncodableMap{{"id", app.id},
                                {"name", app.name},
                                {"cpu", app.cpu},
                                {"memoryGb", app.memory_gb}});
  }
  return list;
}

// The channel and new level or mute in the arguments of a volume call.
std::optional<VolumeChange> ReadChange(const std::string& method,
                                       const EncodableValue* arguments) {
  const auto* map =
      arguments ? std::get_if<EncodableMap>(arguments) : nullptr;
  if (!map) {
    return std::nullopt;
  }
  const auto find = [map](const char* name) {
    const auto entry = map->find(EncodableValue(name));
    return entry == map->end() ? nullptr : &entry->second;
  };
  const auto* channel = find("channel");
  const auto* id = channel ? std::get_if<int32_t>(channel) : nullptr;
  if (!id) {
    return std::nullopt;
  }
  VolumeChange change{*id, std::nullopt, std::nullopt};
  if (method == "setLevel") {
    const auto* value = find("level");
    if (const auto* level = value ? std::get_if<int32_t>(value) : nullptr) {
      change.level = *level;
      return change;
    }
  } else if (method == "setMuted") {
    const auto* value = find("muted");
    if (const auto* muted = value ? std::get_if<bool>(value) : nullptr) {
      change.muted = *muted;
      return change;
    }
  }
  return std::nullopt;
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

  volume_channel_ =
      std::make_unique<Channel>(messenger, "docket/volume", codec);
  volume_channel_->SetStreamHandler(MakeHandler(
      volume_sink_,
      [this, window] { volume_.Start(window, kVolumeReady); },
      [this] { volume_.Stop(); }));

  volume_control_channel_ =
      std::make_unique<flutter::MethodChannel<EncodableValue>>(
          messenger, "docket/volume_control", codec);
  volume_control_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<EncodableValue>> result) {
        const auto change = ReadChange(call.method_name(), call.arguments());
        if (!change) {
          result->NotImplemented();
          return;
        }
        volume_.Send(*change);
        result->Success();
      });

  apps_channel_ = std::make_unique<Channel>(messenger, "docket/apps", codec);
  apps_channel_->SetStreamHandler(MakeHandler(
      apps_sink_, [this, window] { apps_.Start(window, kAppsReady); },
      [this] { apps_.Stop(); }));

  icon_channel_ = std::make_unique<flutter::MethodChannel<EncodableValue>>(
      messenger, "docket/app_icon", codec);
  icon_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<EncodableValue>> result) {
        const auto* id = call.arguments()
                             ? std::get_if<int32_t>(call.arguments())
                             : nullptr;
        if (call.method_name() != "read" || !id) {
          result->NotImplemented();
          return;
        }
        std::vector<uint8_t> png = registry_.Icon(*id);
        result->Success(png.empty() ? EncodableValue()
                                    : EncodableValue(std::move(png)));
      });
}

ReaderChannels::~ReaderChannels() {
  monitor_.Stop();
  spotify_.Stop();
  volume_.Stop();
  apps_.Stop();
}

bool ReaderChannels::HandleMessage(UINT message) {
  if (message == kResourcesReady) {
    if (const auto readings = monitor_.Take(); readings && resources_sink_) {
      resources_sink_->Success(Encode(*readings));
    }
    return true;
  }
  if (message == kVolumeReady) {
    if (const auto volume = volume_.Take(); volume && volume_sink_) {
      volume_sink_->Success(Encode(*volume));
    }
    return true;
  }
  if (message == kAppsReady) {
    if (const auto apps = apps_.Take(); apps && apps_sink_) {
      apps_sink_->Success(Encode(*apps));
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
