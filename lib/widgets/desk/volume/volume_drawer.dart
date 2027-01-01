import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/models/app_model.dart';
import 'package:docket/models/volume_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/volume/volume_row.dart';
import 'package:flutter/material.dart';

/// The PC's volume mixer: the whole PC and its microphone on top, then one bar
/// per app.
class VolumeDrawer extends StatefulWidget {
  const VolumeDrawer({
    required this.volume,
    required this.icons,
    required this.onClose,
    super.key,
  });

  final VolumeModel volume;

  /// By the number of the app.
  final Map<int, AppIconModel> icons;
  final VoidCallback onClose;

  @override
  State<VolumeDrawer> createState() => _VolumeDrawerState();
}

class _VolumeDrawerState extends State<VolumeDrawer> {
  static const EdgeInsets _sides = EdgeInsets.symmetric(
    horizontal: AppSpacing.l,
  );

  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    // Takes every touch, so none reaches the pages or closes the drawer.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: Material(
        color: colors.panel,
        clipBehavior: Clip.antiAlias,
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(DeskSizes.drawerRadius),
        ),
        child: SizedBox(
          width: DeskSizes.drawerWidth,
          height: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: DeskSizes.drawerTop),
              _header(colors),
              const SizedBox(height: AppSpacing.s),
              Padding(
                padding: _sides,
                child: VolumeRow(
                  channel: widget.volume.master,
                  label: 'Master',
                  master: true,
                ),
              ),
              if (widget.volume.microphone case final microphone?) ...[
                const SizedBox(height: AppSpacing.s),
                Padding(
                  padding: _sides,
                  child: VolumeRow(
                    channel: microphone,
                    label: 'Microphone',
                    microphone: true,
                  ),
                ),
              ],
              const SizedBox(height: DeskSizes.drawerSectionGap),
              Padding(
                padding: _sides,
                child: Text(
                  'Apps',
                  style: DeskTypography.label.copyWith(color: colors.secondary),
                ),
              ),
              const SizedBox(height: DeskSizes.drawerLabelGap),
              Expanded(child: _apps(colors)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(DeskColors colors) => Padding(
    // The button's touch area is a little wider than the circle that shows.
    padding: const EdgeInsets.only(
      left: AppSpacing.l,
      right: AppSpacing.l - (AppSizes.control - DeskSizes.drawerClose) / 2,
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            'Volume',
            style: DeskTypography.title.copyWith(color: colors.text),
          ),
        ),
        IconButton(
          tooltip: 'Close',
          onPressed: widget.onClose,
          style: IconButton.styleFrom(
            fixedSize: const Size.square(DeskSizes.drawerClose),
            minimumSize: const Size.square(DeskSizes.drawerClose),
            padding: EdgeInsets.zero,
            backgroundColor: colors.track,
            tapTargetSize: MaterialTapTargetSize.padded,
            visualDensity: VisualDensity.standard,
          ),
          icon: DeskIcon(
            DeskGlyph.close,
            size: DeskSizes.volumeIcon,
            color: colors.text,
          ),
        ),
      ],
    ),
  );

  Widget _apps(DeskColors colors) {
    final apps = widget.volume.apps;
    if (apps.isEmpty) {
      return Padding(
        padding: _sides,
        child: Text(
          'No app is using sound',
          style: DeskTypography.body.copyWith(color: colors.secondary),
        ),
      );
    }
    return RawScrollbar(
      controller: _scroll,
      thumbVisibility: true,
      thickness: DeskSizes.drawerScrollbar,
      radius: const Radius.circular(DeskSizes.drawerScrollbar / 2),
      crossAxisMargin: DeskSizes.drawerScrollbarRight,
      thumbColor: colors.track,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: ListView.separated(
          controller: _scroll,
          padding: _sides.copyWith(bottom: AppSpacing.s),
          itemCount: apps.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s),
          itemBuilder: (_, index) => VolumeRow(
            // A bar being dragged stays with its app when the list changes.
            key: ValueKey(apps[index].id),
            channel: apps[index],
            label: apps[index].name,
            icon: widget.icons[apps[index].id],
          ),
          findItemIndexCallback: (key) {
            final index = apps.indexWhere((app) => ValueKey(app.id) == key);
            return index < 0 ? null : index;
          },
        ),
      ),
    );
  }
}
