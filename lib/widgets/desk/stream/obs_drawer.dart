import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/volume/side_drawer.dart';
import 'package:docket/widgets/desk/volume/volume_drawer.dart';
import 'package:docket/widgets/desk/volume/volume_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// OBS's own mixer: what viewers hear, apart from what the PC plays.
class ObsDrawer extends StatelessWidget {
  const ObsDrawer({
    required this.stream,
    required this.open,
    required this.onClose,
    super.key,
  });

  final StreamModel? stream;
  final bool open;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final stream = this.stream;
    void send(StreamCommand command) => context.read<DeskBloc>().add(
      DeskEvent.streamCommanded(command: command),
    );
    void level(int id, int level) => send(StreamCommand.level(id, level));
    void mute(int id, bool muted) =>
        send(StreamCommand.muted(id, muted: muted));
    return SideDrawer(
      open: open && stream != null,
      closeLabel: 'Close OBS volume',
      onClose: onClose,
      builder: (_) => VolumeDrawer(
        title: 'OBS volume',
        note: 'What viewers hear',
        pinned: [
          if (stream?.microphone case final microphone?)
            VolumeRow(
              channel: microphone,
              label: microphone.name,
              master: true,
              onLevel: (value) => level(microphone.id, value),
              onMuted: (muted) => mute(microphone.id, muted),
            ),
        ],
        sectionLabel: 'Sources',
        emptyText: 'OBS has no other sound',
        channels: stream?.audio ?? const [],
        onLevel: level,
        onMuted: mute,
        onClose: onClose,
      ),
    );
  }
}
