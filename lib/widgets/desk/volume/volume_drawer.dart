import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/volume/volume_row.dart';
import 'package:flutter/material.dart';

/// A volume mixer: the most used bars on top, then one bar per channel. Both
/// the PC's mixer and the one of OBS look like this.
class VolumeDrawer extends StatefulWidget {
  const VolumeDrawer({
    required this.title,
    required this.pinned,
    required this.sectionLabel,
    required this.emptyText,
    required this.channels,
    required this.onLevel,
    required this.onMuted,
    required this.onClose,
    this.note,
    this.icons = const {},
    super.key,
  });

  final String title;
  final String? note;

  /// The bars that stay above the list.
  final List<Widget> pinned;
  final String sectionLabel;
  final String emptyText;
  final List<VolumeChannelModel> channels;
  final void Function(int channel, int level) onLevel;
  final void Function(int channel, bool muted) onMuted;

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
              for (final (index, row) in widget.pinned.indexed) ...[
                if (index > 0) const SizedBox(height: AppSpacing.s),
                Padding(padding: _sides, child: row),
              ],
              const SizedBox(height: DeskSizes.drawerSectionGap),
              Padding(
                padding: _sides,
                child: Text(
                  widget.sectionLabel,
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: AppSpacing.m,
            children: [
              Text(
                widget.title,
                style: DeskTypography.title.copyWith(color: colors.text),
              ),
              if (widget.note case final note?)
                Flexible(
                  child: Text(
                    note,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DeskTypography.caption.copyWith(
                      color: colors.secondary,
                    ),
                  ),
                ),
            ],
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
    final apps = widget.channels;
    if (apps.isEmpty) {
      return Padding(
        padding: _sides,
        child: Text(
          widget.emptyText,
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
            onLevel: (level) => widget.onLevel(apps[index].id, level),
            onMuted: (muted) => widget.onMuted(apps[index].id, muted),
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
