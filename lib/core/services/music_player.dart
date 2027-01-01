import 'package:docket/models/song_model/song_model.dart';

/// A music app on the PC that Docket can follow and control.
abstract interface class MusicPlayer {
  /// What it plays, or null for nothing. The player is only read while
  /// somebody listens.
  Stream<PlayerModel?> watch();

  Future<void> control(MusicCommand command);
}
