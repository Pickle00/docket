import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/app_model.dart';
import 'package:docket/models/volume_model.dart';
import 'package:docket/widgets/desk/app_icon.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/volume/volume_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A mute button and a bar for one channel of the mixer.
class VolumeRow extends StatelessWidget {
  const VolumeRow({
    required this.channel,
    required this.label,
    this.master = false,
    this.microphone = false,
    this.icon,
    super.key,
  });

  final VolumeChannelModel channel;
  final String label;
  final bool master;
  final bool microphone;

  /// Only apps have one. Without it the row shows a speaker.
  final AppIconModel? icon;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final muted = channel.muted;
    return Row(
      children: [
        IconButton(
          tooltip: muted ? 'Unmute $label' : 'Mute $label',
          onPressed: () => context.read<DeskBloc>().add(
            DeskEvent.muteChanged(channel: channel.id, muted: !muted),
          ),
          style: IconButton.styleFrom(
            fixedSize: const Size.square(DeskSizes.volumeBar),
            padding: EdgeInsets.zero,
            backgroundColor: muted
                ? colors.alert.withValues(alpha: DeskSizes.tintOpacity)
                : colors.track,
          ),
          // The crossed icon says it too, where night mode has one color.
          icon: _picture(colors),
        ),
        const SizedBox(width: DeskSizes.volumeBarGap),
        Expanded(
          child: VolumeBar(
            label: label,
            level: channel.level,
            muted: muted,
            master: master,
            onChanged: (level) => context.read<DeskBloc>().add(
              DeskEvent.levelChanged(channel: channel.id, level: level),
            ),
          ),
        ),
      ],
    );
  }

  Widget _picture(DeskColors colors) {
    final muted = channel.muted;
    final color = muted ? colors.alert : colors.text;
    if (icon == null) {
      final glyph = microphone
          ? (muted ? DeskGlyph.micOff : DeskGlyph.mic)
          : (muted ? DeskGlyph.muted : DeskGlyph.volume);
      return DeskIcon(glyph, size: DeskSizes.volumeIcon, color: color);
    }
    if (!muted) return AppIcon(icon: icon, size: DeskSizes.volumeAppIcon);
    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: DeskSizes.mutedIconOpacity,
          child: AppIcon(icon: icon, size: DeskSizes.volumeAppIconMuted),
        ),
        DeskIcon(DeskGlyph.slash, size: DeskSizes.volumeSlash, color: color),
      ],
    );
  }
}
