import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/screens/edit_scene_screen/widgets/color_picker_panel.dart';
import 'package:docket/screens/edit_scene_screen/widgets/color_swatches.dart';
import 'package:docket/screens/edit_scene_screen/widgets/icon_grid.dart';
import 'package:docket/screens/edit_scene_screen/widgets/scene_preview.dart';
import 'package:docket/widgets/action_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SceneForm extends StatefulWidget {
  const SceneForm({required this.entry, super.key});

  final ArrangedScene entry;

  @override
  State<SceneForm> createState() => _SceneFormState();
}

class _SceneFormState extends State<SceneForm> {
  late final TextEditingController _name = TextEditingController(
    text: sceneName(widget.entry),
  );
  late SceneIcon _icon = widget.entry.pref.icon;
  late int _color = widget.entry.pref.color;
  bool _picking = false;

  static const int _maxName = 40;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    context.read<StreamSettingsBloc>().add(
      StreamSettingsEvent.sceneEdited(
        key: widget.entry.pref.key,
        name: name.isEmpty || name == widget.entry.scene.name ? null : name,
        icon: _icon,
        color: _color,
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final preview = _preview(context);
      if (constraints.maxWidth < AppSizes.compactBreakpoint) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.l,
          children: [preview, _fields(context)],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: AppSpacing.l,
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.sceneFormWidth,
              ),
              child: _fields(context),
            ),
          ),
          preview,
        ],
      );
    },
  );

  Widget _fields(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        Text('Name on your phone', style: text.titleMedium),
        TextField(
          controller: _name,
          maxLength: _maxName,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _save(),
          decoration: const InputDecoration(counterText: ''),
        ),
        Text('Called ${widget.entry.scene.name} in OBS', style: text.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        Text('Icon', style: text.titleMedium),
        IconGrid(
          selected: _icon,
          color: _color,
          onSelected: (icon) => setState(() => _icon = icon),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text('Colour', style: text.titleMedium),
        ColorSwatches(
          selected: _color,
          picking: _picking,
          onSelected: (color) => setState(() {
            _color = color;
            _picking = false;
          }),
          onCustom: () => setState(() => _picking = true),
        ),
        const SizedBox(height: AppSpacing.s),
        ActionRow(
          children: [
            FilledButton(onPressed: _save, child: const Text('Save')),
            FilledButton.tonal(
              onPressed: () =>
                  setState(() => _name.text = widget.entry.scene.name),
              child: const Text('Use the OBS name'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _preview(BuildContext context) => SizedBox(
    width: AppSizes.previewPanelWidth,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s,
      children: [
        Text('On your phone', style: Theme.of(context).textTheme.titleMedium),
        ScenePreview(
          name: _name.text.trim().isEmpty
              ? widget.entry.scene.name
              : _name.text.trim(),
          icon: _icon,
          color: _color,
        ),
        if (_picking)
          ColorPickerPanel(
            color: _color,
            onChanged: (color) => setState(() => _color = color),
            onDone: () => setState(() => _picking = false),
          ),
      ],
    ),
  );
}
