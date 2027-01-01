import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/app_usage_utils.dart';
import 'package:flutter/material.dart';

/// A pill with CPU and Memory. The one in use is filled.
class AppSortSwitch extends StatelessWidget {
  const AppSortSwitch({required this.sort, required this.onChanged, super.key});

  final AppSort sort;
  final ValueChanged<AppSort> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    // Taller than the pill, so that it is easy to tap.
    return SizedBox(
      width: DeskSizes.appSwitchWidth,
      height: AppSizes.control,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: DeskSizes.appSwitchHeight,
            padding: const EdgeInsets.all(DeskSizes.appSwitchInset),
            decoration: BoxDecoration(
              color: colors.panel,
              borderRadius: BorderRadius.circular(AppRadii.pill),
            ),
            child: AnimatedAlign(
              duration: AppMotion.short,
              alignment: sort == AppSort.cpu
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 1 / AppSort.values.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.text,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (final option in AppSort.values)
                Expanded(child: _option(colors, option)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _option(DeskColors colors, AppSort option) => Semantics(
    button: true,
    selected: option == sort,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(option),
      child: SizedBox(
        height: AppSizes.control,
        child: Center(
          child: Text(
            option.label,
            maxLines: 1,
            style: DeskTypography.caption.copyWith(
              color: option == sort ? colors.screen : colors.secondary,
            ),
          ),
        ),
      ),
    ),
  );
}
