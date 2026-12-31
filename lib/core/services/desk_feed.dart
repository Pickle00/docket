import 'package:docket/models/desk_model.dart';
import 'package:docket/models/song_model.dart';

/// Where the display gets its content. On the phone that is the connected PC.
/// On the PC it is the same news before it is sent, for the preview.
abstract interface class DeskFeed {
  Stream<DeskUpdate> get updates;

  void start();
  Future<void> stop();
  void control(MusicCommand command);
}
