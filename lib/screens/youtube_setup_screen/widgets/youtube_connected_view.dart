import 'dart:typed_data';

import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/blocs/youtube_setup_bloc/youtube_setup_bloc.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/sending_utils.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Says that the extension is there, and lets go of it.
class YoutubeStatus extends StatelessWidget {
  const YoutubeStatus({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.m,
    children: [
      const StatusLine(text: 'Extension connected', color: AppColors.ok),
      FilledButton.tonal(
        onPressed: () {
          context.read<YoutubeSetupBloc>().add(
            const YoutubeSetupEvent.disconnected(),
          );
          context.pop();
        },
        child: const Text('Disconnect'),
      ),
    ],
  );
}

class YoutubeConnectedView extends StatelessWidget {
  const YoutubeConnectedView({required this.state, super.key});

  final YoutubeSetupSuccess state;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        if (state.problem case final problem?)
          StatusLine(text: problem, color: AppColors.alert),
        _song(context, state.player),
        AppPanel(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.m,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Browser extension', style: text.titleMedium),
                  Text(
                    'Linked to this PC. It only reads music.youtube.com.',
                    style: text.bodySmall,
                  ),
                ],
              ),
              Row(
                spacing: AppSpacing.m,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your key', style: text.titleMedium),
                        Text(
                          'Copy it again to set up another browser.',
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton.tonal(
                    onPressed: () => context.read<YoutubeSetupBloc>().add(
                      const YoutubeSetupEvent.keyCopied(),
                    ),
                    child: Text(state.copied ? 'Copied' : 'Copy key'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _song(BuildContext context, PlayerModel? player) {
    final text = Theme.of(context).textTheme;
    return AppPanel(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: MergeSemantics(
        child: Row(
          spacing: AppSpacing.m,
          children: [
            _art(context, player?.cover),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player?.title ?? 'Nothing is playing',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleMedium,
                  ),
                  Text(
                    player == null
                        ? 'Play a song in YouTube Music'
                        : 'From ${sourceName(player.source)}',
                    style: text.bodySmall,
                  ),
                  if (player != null) _lyrics(player, text.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Known only once Docket has looked for them, which it does for the song it
  /// sends to a phone.
  Widget _lyrics(PlayerModel player, TextStyle? style) =>
      BlocSelector<DeskBloc, DeskState, String?>(
        selector: (state) =>
            state is DeskSuccess && state.desk.song?.title == player.title
            ? lyricsFound(state.desk.lyrics)
            : null,
        builder: (_, found) =>
            found == null ? const SizedBox.shrink() : Text(found, style: style),
      );

  Widget _art(BuildContext context, Uint8List? cover) {
    final blank = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Icon(Icons.music_note_rounded),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: SizedBox.square(
        dimension: AppSizes.cardArt,
        child: cover == null
            ? blank
            : Image.memory(
                cover,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => blank,
              ),
      ),
    );
  }
}
