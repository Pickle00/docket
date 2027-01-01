import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/desk/stream/scene_tile.dart';
import 'package:flutter/material.dart';

/// The scene's button as the phone draws it while it is live.
class ScenePreview extends StatelessWidget {
  const ScenePreview({
    required this.name,
    required this.icon,
    required this.color,
    super.key,
  });

  final String name;
  final SceneIcon icon;
  final int color;

  @override
  Widget build(BuildContext context) => AppPanel(
    padding: const EdgeInsets.all(AppSpacing.m),
    child: Center(
      child: SizedBox(
        width: AppSizes.previewTileWidth,
        height: AppSizes.previewTileHeight,
        child: SceneTile(
          name: name,
          icon: icon,
          color: color,
          active: true,
          large: true,
        ),
      ),
    ),
  );
}
