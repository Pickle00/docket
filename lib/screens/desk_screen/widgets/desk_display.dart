import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/blocs/desk_place_bloc/desk_place_bloc.dart';
import 'package:docket/blocs/display_settings_bloc/display_settings_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/display_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/display_settings_model/display_settings_model.dart';
import 'package:docket/widgets/desk/desk_canvas.dart';
import 'package:docket/widgets/desk/desk_page_memory.dart';
import 'package:docket/widgets/desk/desk_pages.dart';
import 'package:docket/widgets/desk/every_minute.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// The desk display itself, filling the phone's screen.
class DeskDisplay extends StatelessWidget {
  const DeskDisplay({required this.pcName, super.key});

  final String pcName;

  @override
  Widget build(BuildContext context) {
    final settings = context.select<DisplaySettingsBloc, DisplaySettingsModel>(
      (bloc) => switch (bloc.state) {
        DisplaySettingsSuccess(:final settings) => settings,
        _ => const DisplaySettingsModel(),
      },
    );
    // The pagers ask where they were once, so wait until that is known.
    final placeRead = context.select<DeskPlaceBloc, bool>(
      (bloc) => bloc.state is DeskPlaceSuccess || bloc.state is DeskPlaceError,
    );
    if (!placeRead) return ColoredBox(color: DeskColors.day.screen);
    final places = context.read<DeskPlaceBloc>();
    return DeskPageMemory(
      pageOf: (panel) => switch (places.state) {
        DeskPlaceSuccess(:final place) => place.pages[panel] ?? 0,
        _ => 0,
      },
      onPage: (panel, page) =>
          places.add(DeskPlaceEvent.moved(panel: panel, page: page)),
      child: DeskCanvas(
        child: EveryMinute(
          builder: (context, now) {
            final night = isNightAt(settings, now);
            return Theme(
              data: Theme.of(context).copyWith(
                extensions: [night ? DeskColors.dark : DeskColors.day],
              ),
              child: Transform.translate(
                offset: pixelShiftAt(now),
                child: BlocSelector<DeskBloc, DeskState, DeskModel>(
                  selector: (state) =>
                      state is DeskSuccess ? state.desk : const DeskModel(),
                  builder: (context, desk) => Stack(
                    fit: StackFit.expand,
                    children: [
                      DeskPages(
                        desk: desk,
                        onSettings: () => context.push(AppRoutes.phoneSettings),
                      ),
                      if (!desk.connected) _Disconnected(pcName: pcName),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Says that what is on screen is from before. Tapping it opens the settings.
class _Disconnected extends StatelessWidget {
  const _Disconnected({required this.pcName});

  final String pcName;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: DeskSizes.dotGap),
        child: TextButton.icon(
          onPressed: () => context.push(AppRoutes.phoneSettings),
          style: TextButton.styleFrom(
            backgroundColor: colors.panel,
            foregroundColor: colors.text,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
          ),
          icon: const Icon(Icons.link_off_rounded),
          label: Text(
            'Not connected. Waiting for $pcName',
            style: DeskTypography.caption,
          ),
        ),
      ),
    );
  }
}
