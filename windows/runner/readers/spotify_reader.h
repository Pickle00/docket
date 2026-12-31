#ifndef RUNNER_READERS_SPOTIFY_READER_H_
#define RUNNER_READERS_SPOTIFY_READER_H_

#include <windows.h>

#include <condition_variable>
#include <cstdint>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

// What the Spotify desktop app is playing at one moment.
struct SongReading {
  std::string title;  // Empty when Spotify is closed or has no song.
  std::string artist;
  std::string album;
  int64_t duration_ms = 0;
  int64_t position_ms = 0;
  bool playing = false;
  // The picture file as Spotify gave it, empty when there is none.
  std::vector<uint8_t> cover;
};

// Follows the Spotify desktop app through Windows' own media controls, on its
// own thread. Other players, including browsers, are ignored.
class SpotifyReader {
 public:
  enum class Command { kPrevious, kPlayPause, kNext };

  SpotifyReader() = default;
  ~SpotifyReader();

  SpotifyReader(const SpotifyReader&) = delete;
  SpotifyReader& operator=(const SpotifyReader&) = delete;

  // Posts |message| to |window| whenever Take() has something new.
  void Start(HWND window, UINT message);
  void Stop();

  // Ignored while stopped.
  void Send(Command command);

  std::optional<SongReading> Take();

 private:
  void Run(HWND window, UINT message);
  void Publish(SongReading reading, HWND window, UINT message);

  std::thread thread_;
  std::mutex mutex_;
  std::condition_variable wake_;
  bool stopping_ = false;
  bool changed_ = false;
  std::vector<Command> commands_;
  std::optional<SongReading> latest_;
};

#endif  // RUNNER_READERS_SPOTIFY_READER_H_
