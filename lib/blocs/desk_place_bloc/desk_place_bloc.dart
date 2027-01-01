import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/repositories/desk_place_repo/desk_place_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desk_place_bloc.freezed.dart';
part 'desk_place_event.dart';
part 'desk_place_state.dart';

class DeskPlaceBloc extends Bloc<DeskPlaceEvent, DeskPlaceState> {
  DeskPlaceBloc({required DeskPlaceRepo repo})
    : _repo = repo,
      super(const DeskPlaceState.initial()) {
    on<DeskPlaceStarted>(_onStarted);
    on<DeskPlaceMoved>(_onMoved);
  }

  final DeskPlaceRepo _repo;

  Future<void> _onStarted(
    DeskPlaceStarted event,
    Emitter<DeskPlaceState> emit,
  ) async {
    emit(const DeskPlaceState.loading());
    try {
      emit(DeskPlaceState.success(place: await _repo.load()));
    } on StorageException catch (e) {
      emit(
        DeskPlaceState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Couldn't read where you left off.",
          ),
        ),
      );
    }
  }

  Future<void> _onMoved(
    DeskPlaceMoved event,
    Emitter<DeskPlaceState> emit,
  ) async {
    final before = switch (state) {
      DeskPlaceSuccess(:final place) => place,
      _ => const DeskPlaceModel(),
    };
    final place = before.copyWith(
      pages: {...before.pages, event.panel: event.page},
    );
    emit(DeskPlaceState.success(place: place));
    try {
      await _repo.save(place);
    } on StorageException catch (e, stackTrace) {
      // The pages stay as they are on screen, so there is nothing to show.
      addError(e, stackTrace);
    }
  }
}
