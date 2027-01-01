import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/widgets/desk/stream/scene_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SceneRow extends StatelessWidget {
  const SceneRow({
    required this.entry,
    required this.index,
    required this.divided,
    required this.full,
    super.key,
  });

  final ArrangedScene entry;
  final int index;

  /// Draws a line below, where the first screen of the phone ends.
  final bool divided;

  /// Whether the phone has no room for another scene.
  final bool full;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pref = entry.pref;
    final name = sceneName(entry);
    final row = Row(
      spacing: AppSpacing.s,
      children: [
        ReorderableDragStartListener(
          index: index,
          child: MouseRegion(
            cursor: SystemMouseCursors.grab,
            child: Icon(
              Icons.drag_indicator_rounded,
              size: AppSizes.iconSmall,
              color: theme.colorScheme.onSurfaceVariant,
              semanticLabel: 'Drag to move $name',
            ),
          ),
        ),
        SceneBadge(
          icon: pref.icon,
          color: pref.color,
          size: AppSizes.sceneRowBadge,
          radius: AppSizes.sceneRowBadgeRadius,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge,
              ),
              Text(
                name == entry.scene.name
                    ? 'Same as in OBS'
                    : 'In OBS: ${entry.scene.name}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Edit $name',
          onPressed: () => context.push(AppRoutes.obsScene, extra: pref.key),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
          icon: const Icon(Icons.edit_outlined, size: AppSizes.iconSmall),
        ),
        Semantics(
          label: 'Show $name on the phone',
          child: Switch(
            value: pref.shown,
            onChanged: pref.shown || !full
                ? (shown) => context.read<StreamSettingsBloc>().add(
                    StreamSettingsEvent.sceneShown(key: pref.key, shown: shown),
                  )
                : null,
          ),
        ),
      ],
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSizes.sceneRowHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          row,
          if (divided) const Divider(height: AppSpacing.s),
        ],
      ),
    );
  }
}
