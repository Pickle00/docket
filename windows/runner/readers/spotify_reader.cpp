#include "readers/spotify_reader.h"

#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Media.Control.h>
#include <winrt/Windows.Storage.Streams.h>

#include <algorithm>
#include <chrono>
#include <cwctype>

#include "readers/text.h"

namespace {

namespace media = winrt::Windows::Media::Control;
using Session = media::GlobalSystemMediaTransportControlsSession;
using SessionManager = media::GlobalSystemMediaTransportControlsSessionManager;
using Status = media::GlobalSystemMediaTransportControlsSessionPlaybackStatus;
using std::chrono::milliseconds;

// Windows announces a new title before its cover and length are ready.
constexpr milliseconds kSettle{700};
constexpr int kSettleRounds = 3;
constexpr milliseconds kIdle{10000};
constexpr uint32_t kMaxCoverBytes = 4 * 1024 * 1024;

int64_t Milliseconds(winrt::Windows::Foundation::TimeSpan span) {
  return std::chrono::duration_cast<milliseconds>(span).count();
}

bool IsSpotify(const Session& session) {
  std::wstring id(session.SourceAppUserModelId());
  std::transform(id.begin(), id.end(), id.begin(), ::towlower);
  // "Spotify.exe", or "SpotifyAB.SpotifyMusic_..." from the Microsoft Store.
  return id.rfind(L"spotify", 0) == 0;
}

std::vector<uint8_t> ReadCover(
    const winrt::Windows::Storage::Streams::IRandomAccessStreamReference&
        reference) {
  if (!reference) {
    return {};
  }
  try {
    const auto stream = reference.OpenReadAsync().get();
    const auto size = static_cast<uint32_t>(
        std::min<uint64_t>(stream.Size(), kMaxCoverBytes + 1ull));
    if (size == 0 || size > kMaxCoverBytes) {
      return {};
    }
    winrt::Windows::Storage::Streams::Buffer buffer(size);
    const auto filled =
        stream
            .ReadAsync(buffer, size,
                       winrt::Windows::Storage::Streams::InputStreamOptions::
                           None)
            .get();
    return {filled.data(), filled.data() + filled.Length()};
  } catch (const winrt::hresult_error&) {
    return {};
  }
}

SongReading Read(const Session& session) {
  SongReading reading;
  if (!session) {
    return reading;
  }
  const auto properties = session.TryGetMediaPropertiesAsync().get();
  reading.title = Utf8FromWide(properties.Title());
  if (reading.title.empty()) {
    return reading;
  }
  reading.artist = Utf8FromWide(properties.Artist());
  reading.album = Utf8FromWide(properties.AlbumTitle());
  reading.playing =
      session.GetPlaybackInfo().PlaybackStatus() == Status::Playing;
  const auto timeline = session.GetTimelineProperties();
  reading.duration_ms =
      Milliseconds(timeline.EndTime() - timeline.StartTime());
  int64_t position = Milliseconds(timeline.Position());
  if (reading.playing) {
    // The position is from the last update, which can be seconds ago.
    position += std::max<int64_t>(
        0, Milliseconds(winrt::clock::now() - timeline.LastUpdatedTime()));
  }
  reading.position_ms =
      std::clamp<int64_t>(position, 0, std::max<int64_t>(reading.duration_ms, 0));
  reading.cover = ReadCover(properties.Thumbnail());
  return reading;
}

}  // namespace

SpotifyReader::~SpotifyReader() { Stop(); }

void SpotifyReader::Start(HWND window, UINT message) {
  Stop();
  stopping_ = false;
  changed_ = true;
  thread_ = std::thread([this, window, message] {
    winrt::init_apartment();
    try {
      Run(window, message);
    } catch (const winrt::hresult_error&) {
      // Windows without media controls: there is no song to show.
      Publish({}, window, message);
    }
    winrt::uninit_apartment();
  });
}

void SpotifyReader::Stop() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
  }
  wake_.notify_all();
  if (thread_.joinable()) {
    thread_.join();
  }
  commands_.clear();
  latest_.reset();
}

void SpotifyReader::Send(Command command) {
  if (!thread_.joinable()) {
    return;
  }
  {
    std::lock_guard<std::mutex> lock(mutex_);
    commands_.push_back(command);
  }
  wake_.notify_all();
}

std::optional<SongReading> SpotifyReader::Take() {
  std::lock_guard<std::mutex> lock(mutex_);
  std::optional<SongReading> reading = std::move(latest_);
  latest_.reset();
  return reading;
}

void SpotifyReader::Publish(SongReading reading, HWND window, UINT message) {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    latest_ = std::move(reading);
  }
  ::PostMessage(window, message, 0, 0);
}

void SpotifyReader::Run(HWND window, UINT message) {
  const auto changed = [this](const auto&, const auto&) {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      changed_ = true;
    }
    wake_.notify_all();
  };
  const auto manager = SessionManager::RequestAsync().get();
  const auto sessions_changed =
      manager.SessionsChanged(winrt::auto_revoke, changed);

  Session session{nullptr};
  Session::MediaPropertiesChanged_revoker properties_changed;
  Session::PlaybackInfoChanged_revoker playback_changed;
  Session::TimelinePropertiesChanged_revoker timeline_changed;
  std::string title;
  int settling = 0;

  while (true) {
    std::vector<Command> commands;
    {
      std::unique_lock<std::mutex> lock(mutex_);
      wake_.wait_for(lock, settling > 0 ? kSettle : kIdle, [this] {
        return stopping_ || changed_ || !commands_.empty();
      });
      if (stopping_) {
        return;
      }
      changed_ = false;
      commands.swap(commands_);
    }
    try {
      Session found{nullptr};
      for (const auto& candidate : manager.GetSessions()) {
        if (IsSpotify(candidate)) {
          found = candidate;
          break;
        }
      }
      if (found != session) {
        session = found;
        properties_changed.revoke();
        playback_changed.revoke();
        timeline_changed.revoke();
        if (session) {
          properties_changed =
              session.MediaPropertiesChanged(winrt::auto_revoke, changed);
          playback_changed =
              session.PlaybackInfoChanged(winrt::auto_revoke, changed);
          timeline_changed =
              session.TimelinePropertiesChanged(winrt::auto_revoke, changed);
        }
      }
      for (const Command command : commands) {
        if (!session) {
          break;
        }
        switch (command) {
          case Command::kPrevious:
            session.TrySkipPreviousAsync().get();
            break;
          case Command::kPlayPause:
            session.TryTogglePlayPauseAsync().get();
            break;
          case Command::kNext:
            session.TrySkipNextAsync().get();
            break;
        }
      }
      SongReading reading = Read(session);
      if (reading.title != title) {
        title = reading.title;
        settling = kSettleRounds;
      } else if (settling > 0) {
        --settling;
      }
      Publish(std::move(reading), window, message);
    } catch (const winrt::hresult_error&) {
      // Spotify closed while it was being read. SessionsChanged follows.
      session = nullptr;
      Publish({}, window, message);
    }
  }
}
