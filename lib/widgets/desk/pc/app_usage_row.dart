import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/app_usage_utils.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/widgets/desk/app_icon.dart';
import 'package:docket/widgets/desk/glide.dart';
import 'package:flutter/material.dart';

/// One app in the list, with a bar behind it as long as its share.
class AppUsageRow extends StatelessWidget {
  const AppUsageRow({
    required this.app,
    required this.icon,
    required this.share,
    required this.percent,
    super.key,
  });

  final AppUsageModel app;
  final AppIconModel? icon;

  /// From 0 to 1, compared with the app that uses the most.
  final double share;
  final double? percent;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final tint = appTint(icon, colors, colors.secondary);
    return MergeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DeskSizes.appRowRadius),
        child: ColoredBox(
          color: colors.panel,
          child: SizedBox(
            height: DeskSizes.appRowHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [_bar(tint), _words(colors)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar(Color tint) => Glide(
    value: share.clamp(0.0, 1.0),
    builder: (_, part, _) => FractionallySizedBox(
      alignment: Alignment.centerLeft,
      widthFactor: part,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              tint.withValues(alpha: DeskSizes.appShareStart),
              tint.withValues(alpha: DeskSizes.appShareEnd),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _words(DeskColors colors) => Padding(
    padding: const EdgeInsets.only(
      left: DeskSizes.appRowInset,
      right: DeskSizes.appRowEnd,
    ),
    child: Row(
      spacing: DeskSizes.appRowInset,
      children: [
        AppIcon(icon: icon, size: DeskSizes.appRowIcon),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                app.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DeskTypography.body.copyWith(color: colors.text),
              ),
              Text(
                formatAppMemory(app.memoryGb),
                style: DeskTypography.caption.copyWith(color: colors.secondary),
              ),
            ],
          ),
        ),
        Text(
          formatPercent(percent),
          style: DeskTypography.appShare.copyWith(color: colors.text),
        ),
      ],
    ),
  );
}
