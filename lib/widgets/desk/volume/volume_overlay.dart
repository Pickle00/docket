import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/volume/side_drawer.dart';
import 'package:docket/widgets/desk/volume/volume_drawer.dart';
import 'package:docket/widgets/desk/volume/volume_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The volume button in the corner of every page, and the drawer it opens.
/// Both are gone while [volume] is null.
class VolumeOverlay extends StatefulWidget {
  const VolumeOverlay({required this.volume, required this.icons, super.key});

  final VolumeModel? volume;

  /// By the number of the app.
  final Map<int, AppIconModel> icons;

  @override
  State<VolumeOverlay> createState() => _VolumeOverlayState();
}

class _VolumeOverlayState extends State<VolumeOverlay> {
  bool _open = false;

  @override
  void didUpdateWidget(VolumeOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // It does not come back by itself after a lost connection.
    if (widget.volume == null) _open = false;
  }

  void _show({required bool open}) => setState(() => _open = open);

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final volume = widget.volume;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (volume != null)
          Positioned(
            right: DeskSizes.volumeButtonRight,
            bottom: DeskSizes.volumeButtonBottom,
            child: _button(colors),
          ),
        SideDrawer(
          open: _open && volume != null,
          closeLabel: 'Close volume',
          onClose: () => _show(open: false),
          builder: (context) => _drawer(context, volume!),
        ),
      ],
    );
  }

  Widget _drawer(BuildContext context, VolumeModel volume) {
    void level(int channel, int level) => context.read<DeskBloc>().add(
      DeskEvent.levelChanged(channel: channel, level: level),
    );
    void mute(int channel, bool muted) => context.read<DeskBloc>().add(
      DeskEvent.muteChanged(channel: channel, muted: muted),
    );
    VolumeRow row(
      VolumeChannelModel channel,
      String label, {
      bool master = false,
      bool microphone = false,
    }) => VolumeRow(
      channel: channel,
      label: label,
      master: master,
      microphone: microphone,
      onLevel: (value) => level(channel.id, value),
      onMuted: (muted) => mute(channel.id, muted),
    );
    return VolumeDrawer(
      title: 'Volume',
      pinned: [
        row(volume.master, 'Master', master: true),
        if (volume.microphone case final microphone?)
          row(microphone, 'Microphone', microphone: true),
      ],
      sectionLabel: 'Apps',
      emptyText: 'No app is using sound',
      channels: volume.apps,
      icons: widget.icons,
      onLevel: level,
      onMuted: mute,
      onClose: () => _show(open: false),
    );
  }

  Widget _button(DeskColors colors) => IconButton(
    tooltip: 'Volume',
    onPressed: () => _show(open: true),
    style: IconButton.styleFrom(
      fixedSize: const Size.square(DeskSizes.volumeButton),
      minimumSize: const Size.square(DeskSizes.volumeButton),
      padding: EdgeInsets.zero,
      backgroundColor: colors.panel,
      tapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
    ),
    icon: DeskIcon(
      DeskGlyph.volume,
      size: DeskSizes.volumeButtonIcon,
      color: colors.text,
    ),
  );
}
