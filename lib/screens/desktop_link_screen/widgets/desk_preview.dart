import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/desk_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A small copy of the phone, to see that it is working: its Home page, or the
/// stream while live.
class DeskPreview extends StatelessWidget {
  const DeskPreview({super.key});

  @override
  Widget build(BuildContext context) {
    // Nothing is rebuilt for a window that is closed to the tray.
    final visible = TickerMode.valuesOf(context).enabled;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.previewWidth),
        child: AspectRatio(
          aspectRatio: DeskSizes.width / DeskSizes.height,
          child: Container(
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadii.widget),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: AppSizes.outline,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadii.widget),
            ),
            child: visible ? const _Pages() : null,
          ),
        ),
      ),
    );
  }
}

class _Pages extends StatelessWidget {
  const _Pages();

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Preview of the phone',
    excludeSemantics: true,
    // It is a picture. The buttons on it are pressed on the phone.
    child: ExcludeFocus(
      child: IgnorePointer(
        child: FittedBox(
          child: SizedBox(
            width: DeskSizes.width,
            height: DeskSizes.height,
            child: MediaQuery.withNoTextScaling(
              child: BlocSelector<DeskBloc, DeskState, DeskModel>(
                selector: (state) =>
                    state is DeskSuccess ? state.desk : const DeskModel(),
                builder: (_, desk) => RepaintBoundary(
                  child: DeskPages(desk: desk, followStream: true),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
