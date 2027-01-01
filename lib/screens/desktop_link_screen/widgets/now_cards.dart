import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/sending_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/desk/pc/nested_rings.dart';
import 'package:docket/widgets/desk/song_cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The song and the PC readings that are being sent.
class NowCards extends StatelessWidget {
  const NowCards({super.key});

  @override
  Widget build(BuildContext context) {
    if (!TickerMode.valuesOf(context).enabled) return const SizedBox.shrink();
    return BlocSelector<DeskBloc, DeskState, DeskModel>(
      selector: (state) =>
          state is DeskSuccess ? state.desk : const DeskModel(),
      builder: (context, desk) {
        final cards = [_song(desk), _usage(desk)];
        return LayoutBuilder(
          builder: (context, constraints) =>
              constraints.maxWidth < AppSizes.compactBreakpoint
              ? Column(spacing: AppSpacing.m, children: cards)
              : Row(
                  spacing: AppSpacing.m,
                  children: [for (final card in cards) Expanded(child: card)],
                ),
        );
      },
    );
  }

  Widget _song(DeskModel desk) {
    final song = desk.song;
    return _Card(
      art: SongCover(
        cover: desk.cover,
        size: AppSizes.cardArt,
        radius: AppRadii.md,
      ),
      title: song?.title ?? 'Nothing is playing',
      lines: song == null
          ? const ['Play a song on this PC']
          : ['From ${sourceName(song.source)}', lyricsFound(desk.lyrics)],
    );
  }

  Widget _usage(DeskModel desk) {
    final pc = desk.history.lastOrNull?.resources;
    return _Card(
      art: SizedBox.square(
        dimension: AppSizes.cardArt,
        child: FittedBox(child: NestedRings(pc: pc)),
      ),
      title: 'PC usage',
      lines: [sendingRate(desk.history), missingReading(pc)],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.art, required this.title, required this.lines});

  final Widget art;
  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppPanel(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: MergeSemantics(
        child: Row(
          spacing: AppSpacing.m,
          children: [
            art,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleMedium,
                  ),
                  for (final line in lines)
                    Text(
                      line,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
