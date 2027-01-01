import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/desk_model.dart';
import 'package:docket/models/desk_place_model.dart';
import 'package:docket/widgets/desk/clock/clock_page.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/home/home_page.dart';
import 'package:docket/widgets/desk/mic/mic_overlay.dart';
import 'package:docket/widgets/desk/music/music_page.dart';
import 'package:docket/widgets/desk/pc/pc_page.dart';
import 'package:docket/widgets/desk/volume/volume_overlay.dart';
import 'package:flutter/material.dart';

/// Home, Music, PC, and Clock, side by side, with the microphone button and
/// the volume mixer over them.
class DeskPages extends StatelessWidget {
  const DeskPages({required this.desk, this.onSettings, super.key});

  final DeskModel desk;
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) => Material(
    color: DeskColors.of(context).screen,
    child: Stack(
      fit: StackFit.expand,
      children: [
        DeskPager(
          panel: DeskPanel.screens,
          dotsAlignment: Alignment.bottomCenter,
          dotsPadding: const EdgeInsets.only(bottom: DeskSizes.dotsBottom),
          pages: [
            _fade(HomePage(desk: desk)),
            _fade(MusicPage(desk: desk)),
            _fade(PcPage(desk: desk)),
            ClockPage(onSettings: onSettings),
          ],
        ),
        MicOverlay(
          microphone: desk.volume?.microphone,
          child: VolumeOverlay(volume: desk.volume, icons: desk.icons),
        ),
      ],
    ),
  );

  /// What came from the PC is dimmed while there is no connection to it.
  Widget _fade(Widget page) => Opacity(
    opacity: desk.connected ? 1 : DeskSizes.staleOpacity,
    child: page,
  );
}
