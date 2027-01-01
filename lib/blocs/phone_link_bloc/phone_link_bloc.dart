import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/repositories/phone_link_repo/phone_link_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'phone_link_bloc.freezed.dart';
part 'phone_link_event.dart';
part 'phone_link_state.dart';

class PhoneLinkBloc extends Bloc<PhoneLinkEvent, PhoneLinkState> {
  PhoneLinkBloc({required PhoneLinkRepo repo})
    : _repo = repo,
      super(const PhoneLinkState.initial()) {
    on<PhoneLinkStarted>(_onStarted);
    on<PhoneLinkResumed>((_, _) => _repo.refreshNetwork());
    on<PhoneVisibilityChanged>(
      (event, _) => _repo.setVisible(visible: event.visible),
    );
    on<PhoneCodeConfirmed>((_, _) => _repo.confirmCode());
    on<PhoneCodeRejected>((_, _) => _repo.rejectCode());
    on<PhoneRenamed>(
      (event, emit) => _save(emit, () => _repo.rename(event.name)),
    );
    on<PhonePcForgotten>(
      (event, emit) => _save(emit, () => _repo.forget(event.id)),
    );
  }

  final PhoneLinkRepo _repo;

  Future<void> _onStarted(
    PhoneLinkStarted event,
    Emitter<PhoneLinkState> emit,
  ) async {
    emit(const PhoneLinkState.loading());
    try {
      emit(PhoneLinkState.success(status: await _repo.start()));
    } on StorageException catch (e) {
      return emit(
        PhoneLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Docket couldn't read its saved keys.",
          ),
        ),
      );
    } on NetworkException catch (e) {
      return emit(
        PhoneLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Docket couldn't open a connection for your PC.",
          ),
        ),
      );
    }
    await emit.forEach(
      _repo.status,
      onData: (status) => PhoneLinkState.success(status: status),
    );
  }

  Future<void> _save(
    Emitter<PhoneLinkState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on StorageException catch (e) {
      emit(
        PhoneLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Docket couldn't save that change.",
          ),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _repo.stop();
    return super.close();
  }
}
