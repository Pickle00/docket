import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:flutter/widgets.dart';

/// Where the pagers below it remember the page they are on. A pager with none
/// above it starts on its first page.
class DeskPageMemory extends InheritedWidget {
  const DeskPageMemory({
    required this.pageOf,
    required this.onPage,
    required super.child,
    super.key,
  });

  final int Function(DeskPanel panel) pageOf;
  final void Function(DeskPanel panel, int page) onPage;

  static DeskPageMemory? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<DeskPageMemory>();

  // A pager asks once, when it is made, and then keeps its own place.
  @override
  bool updateShouldNotify(DeskPageMemory oldWidget) => false;
}
