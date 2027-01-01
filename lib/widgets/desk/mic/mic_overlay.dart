import 'dart:async';

import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/mic/mic_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The microphone button in the corner of every page, the red edge while the PC
/// is muted, and a message right after muting. [child] lies over the button and
/// the edge, and under the message.
class MicOverlay extends StatefulWidget {
  const MicOverlay({required this.microphone, required this.child, super.key});

  /// Null without a connection, or when the PC has no microphone.
  final VolumeChannelModel? microphone;
  final Widget child;

  @override
  State<MicOverlay> createState() => _MicOverlayState();
}

class _MicOverlayState extends State<MicOverlay> {
  /// Set by the button, until the PC says that it did it.
  bool _asked = false;
  Timer? _toast;

  @override
  void didUpdateWidget(MicOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    final muted = widget.microphone?.muted ?? false;
    if (!muted) {
      // Open again, or gone, so the message would be wrong.
      _dismiss();
      if (widget.microphone == null) _asked = false;
    } else if (_asked) {
      _asked = false;
      _toast = Timer(AppMotion.toast, () => setState(_dismiss));
    }
  }

  @override
  void dispose() {
    _toast?.cancel();
    super.dispose();
  }

  void _dismiss() {
    _toast?.cancel();
    _toast = null;
  }

  void _press(VolumeChannelModel microphone) {
    _asked = !microphone.muted;
    context.read<DeskBloc>().add(
      DeskEvent.muteChanged(channel: microphone.id, muted: !microphone.muted),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final microphone = widget.microphone;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (microphone != null)
          Positioned(
            left: DeskSizes.volumeButtonRight,
            bottom: DeskSizes.volumeButtonBottom,
            child: _button(colors, microphone),
          ),
        if (microphone?.muted ?? false)
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(
                  color: colors.alert,
                  width: DeskSizes.micEdge,
                ),
              ),
            ),
          ),
        widget.child,
        if (_toast != null) MicToast(onDismiss: () => setState(_dismiss)),
      ],
    );
  }

  Widget _button(DeskColors colors, VolumeChannelModel microphone) {
    final muted = microphone.muted;
    // At night the alert color is the text color, so the icon turns dark.
    final onAlert = colors.night ? colors.screen : colors.text;
    return IconButton(
      tooltip: muted ? 'Unmute microphone' : 'Mute microphone',
      onPressed: () => _press(microphone),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(DeskSizes.volumeButton),
        minimumSize: const Size.square(DeskSizes.volumeButton),
        padding: EdgeInsets.zero,
        backgroundColor: muted ? colors.alert : colors.panel,
        tapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.standard,
      ),
      icon: DeskIcon(
        muted ? DeskGlyph.micOff : DeskGlyph.mic,
        size: DeskSizes.volumeButtonIcon,
        color: muted ? onAlert : colors.text,
      ),
    );
  }
}
