import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/clock/clock_page.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/home/home_page.dart';
import 'package:docket/widgets/desk/mic/mic_overlay.dart';
import 'package:docket/widgets/desk/music/music_page.dart';
import 'package:docket/widgets/desk/pc/pc_page.dart';
import 'package:docket/widgets/desk/rebuild_on.dart';
import 'package:docket/widgets/desk/stream/obs_drawer.dart';
import 'package:docket/widgets/desk/stream/on_air.dart';
import 'package:docket/widgets/desk/stream/stream_page.dart';
import 'package:docket/widgets/desk/volume/volume_overlay.dart';
import 'package:flutter/material.dart';

/// Home, Music, PC, Clock and, once OBS is set up, Stream, side by side, with
/// the microphone button and the volume mixer over them.
class DeskPages extends StatefulWidget {
  const DeskPages({
    required this.desk,
    this.onSettings,
    this.followStream = false,
    super.key,
  });

  final DeskModel desk;
  final VoidCallback? onSettings;

  /// Turns to the stream while live, for the copy that nobody swipes.
  final bool followStream;

  @override
  State<DeskPages> createState() => _DeskPagesState();
}

class _DeskPagesState extends State<DeskPages> {
  static const int _streamPage = 4;

  final ValueNotifier<int> _page = ValueNotifier(0);

  /// Which of the stream's own pages is shown: 1 is every scene.
  final ValueNotifier<int> _stack = ValueNotifier(0);
  bool _mixer = false;

  @override
  void didUpdateWidget(DeskPages oldWidget) {
    super.didUpdateWidget(oldWidget);
    // It does not come back by itself after OBS or the PC was gone.
    if (!widget.desk.connected ||
        widget.desk.stream?.phase != StreamPhase.ready) {
      _mixer = false;
    }
  }

  @override
  void dispose() {
    _page.dispose();
    _stack.dispose();
    super.dispose();
  }

  void _showMixer({required bool open}) => setState(() => _mixer = open);

  /// The page with every scene has no room for the dots below it.
  bool _dotless(int page) {
    final stream = widget.desk.stream;
    return page == _streamPage &&
        _stack.value == 1 &&
        stream?.phase == StreamPhase.ready &&
        stream!.scenes.length > firstScenes;
  }

  @override
  Widget build(BuildContext context) {
    final desk = widget.desk;
    final stream = desk.stream;
    final live = desk.connected && (stream?.live ?? false);
    return Material(
      color: DeskColors.of(context).screen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DeskPager(
            panel: DeskPanel.screens,
            page: _page,
            show: widget.followStream ? (live ? _streamPage : 0) : null,
            dotless: _dotless,
            dotsChange: _stack,
            dotsAlignment: Alignment.bottomCenter,
            dotsPadding: const EdgeInsets.only(bottom: DeskSizes.dotsBottom),
            pages: [
              _fade((songParts(desk), desk.history), HomePage(desk: desk)),
              _fade(songParts(desk), MusicPage(desk: desk)),
              _fade((desk.history, desk.apps, desk.icons), PcPage(desk: desk)),
              RebuildOn(
                shows: widget.onSettings == null,
                child: ClockPage(onSettings: widget.onSettings),
              ),
              if (stream != null)
                _fade(
                  (stream, desk.history, desk.connected),
                  StreamPage(
                    desk: desk,
                    onMixer: () => _showMixer(open: true),
                    stack: _stack,
                  ),
                ),
            ],
          ),
          if (live && stream!.timerEverywhere)
            ValueListenableBuilder(
              valueListenable: _page,
              builder: (_, page, _) => page == _streamPage
                  ? const SizedBox.shrink()
                  : LiveTab(liveMs: stream.liveMs),
            ),
          MicOverlay(
            microphone: desk.volume?.microphone,
            child: VolumeOverlay(volume: desk.volume, icons: desk.icons),
          ),
          ObsDrawer(
            stream: stream,
            open: _mixer,
            onClose: () => _showMixer(open: false),
          ),
        ],
      ),
    );
  }

  /// What came from the PC is dimmed while there is no connection to it. The
  /// page is built again when [shows] changes.
  Widget _fade(Object shows, Widget page) => Opacity(
    opacity: widget.desk.connected ? 1 : DeskSizes.staleOpacity,
    child: RebuildOn(shows: shows, child: page),
  );
}
