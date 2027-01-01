import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/app_usage_utils.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/widgets/desk/pc/app_sort_switch.dart';
import 'package:docket/widgets/desk/pc/app_usage_row.dart';
import 'package:docket/widgets/desk/pc/busiest_app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The apps that use the PC the most. The PC reads them only while this is on
/// screen.
class TopAppsView extends StatefulWidget {
  const TopAppsView({
    required this.apps,
    required this.icons,
    required this.memoryTotalGb,
    super.key,
  });

  final List<AppUsageModel> apps;

  /// By the number of the app.
  final Map<int, AppIconModel> icons;
  final double? memoryTotalGb;

  @override
  State<TopAppsView> createState() => _TopAppsViewState();
}

class _TopAppsViewState extends State<TopAppsView> {
  AppSort _sort = AppSort.cpu;
  bool _watching = false;
  late DeskBloc _bloc;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bloc = context.read<DeskBloc>();
    // The pager turns tickers off for a page that cannot be seen.
    _watch(TickerMode.valuesOf(context).enabled);
  }

  @override
  void dispose() {
    _watch(false);
    super.dispose();
  }

  void _watch(bool watching) {
    if (watching == _watching || _bloc.isClosed) return;
    _watching = watching;
    _bloc.add(DeskEvent.appsWatched(watching: watching));
  }

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final apps = topApps(widget.apps, _sort);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.margin,
        DeskSizes.marginTop,
        DeskSizes.marginBesideDots,
        DeskSizes.marginBottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: DeskSizes.appColumnGap,
        children: [
          SizedBox(
            width: DeskSizes.appCardWidth,
            child: BusiestAppCard(
              app: apps.firstOrNull,
              icon: widget.icons[apps.firstOrNull?.id],
              sort: _sort,
              memoryTotalGb: widget.memoryTotalGb,
            ),
          ),
          Expanded(child: _list(colors, apps)),
        ],
      ),
    );
  }

  Widget _list(DeskColors colors, List<AppUsageModel> apps) {
    final most = apps.isEmpty ? 0.0 : appAmount(apps.first, _sort);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: DeskSizes.appHeaderHeight,
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    'Top apps',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DeskTypography.pageTitle.copyWith(
                      color: colors.text,
                    ),
                  ),
                ),
              ),
              AppSortSwitch(
                sort: _sort,
                onChanged: (sort) => setState(() => _sort = sort),
              ),
            ],
          ),
        ),
        const SizedBox(height: DeskSizes.appHeaderGap),
        if (apps.isEmpty)
          Text(
            'Looking at your apps',
            style: DeskTypography.body.copyWith(color: colors.secondary),
          ),
        Column(
          spacing: DeskSizes.appRowGap,
          children: [
            for (final app in apps.skip(1))
              AppUsageRow(
                // A row keeps its bar when the apps change places.
                key: ValueKey(app.id),
                app: app,
                icon: widget.icons[app.id],
                share: most > 0 ? appAmount(app, _sort) / most : 0,
                percent: appPercent(app, _sort, widget.memoryTotalGb),
              ),
          ],
        ),
      ],
    );
  }
}
