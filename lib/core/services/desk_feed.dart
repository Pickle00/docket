import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';

/// Where the display gets its content. On the phone that is the connected PC.
/// On the PC it is the same news before it is sent, for the preview.
abstract interface class DeskFeed {
  Stream<DeskUpdate> get updates;

  void start();
  Future<void> stop();
  void control(MusicCommand command);

  /// [channel] is one of the mixer's ids, and [level] runs from 0 to 100.
  void setLevel(int channel, int level);
  void setMuted(int channel, {required bool muted});

  /// The apps that use the most are only read while [watching].
  void watchApps({required bool watching});

  /// Asks OBS on the PC to do something.
  void streamCommand(StreamCommand command);
}
