import 'dart:async';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/services/tray_service.dart';
import 'package:docket/core/utils/link_status_utils.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/repositories/desktop_link_repo/desktop_link_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desktop_link_bloc.freezed.dart';
part 'desktop_link_event.dart';
part 'desktop_link_state.dart';

class DesktopLinkBloc extends Bloc<DesktopLinkEvent, DesktopLinkState> {
  DesktopLinkBloc({required DesktopLinkRepo repo, required TrayService tray})
    : _repo = repo,
      _tray = tray,
      super(const DesktopLinkState.initial()) {
    on<DesktopLinkStarted>(_onStarted);
    on<DesktopPhoneSelected>((event, _) => _repo.connect(event.phone));
    on<DesktopAddressSubmitted>(_onAddressSubmitted);
    on<DesktopPairedPhoneSelected>((event, _) => _repo.waitFor(event.id));
    on<DesktopCodeConfirmed>((_, _) => _repo.confirmCode());
    on<DesktopDisconnected>((_, emit) => _save(emit, _repo.disconnect));
    on<DesktopPairAgainRequested>((_, emit) => _save(emit, _repo.pairAgain));
    on<DesktopPhoneForgotten>(
      (event, emit) => _save(emit, () => _repo.forget(event.id)),
    );
    _trayDisconnects = _tray.disconnects.listen(
      (_) => add(const DesktopLinkEvent.disconnected()),
    );
  }

  final DesktopLinkRepo _repo;
  final TrayService _tray;
  late final StreamSubscription<void> _trayDisconnects;

  Future<void> _onStarted(
    DesktopLinkStarted event,
    Emitter<DesktopLinkState> emit,
  ) async {
    emit(const DesktopLinkState.loading());
    try {
      emit(DesktopLinkState.success(status: await _repo.start()));
    } on StorageException catch (e) {
      return emit(
        DesktopLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Docket couldn't read its saved keys.",
          ),
        ),
      );
    }
    await emit.forEach(
      _repo.status,
      onData: (status) => DesktopLinkState.success(status: status),
    );
  }

  Future<void> _onAddressSubmitted(
    DesktopAddressSubmitted event,
    Emitter<DesktopLinkState> emit,
  ) async {
    try {
      await _repo.connectToAddress(event.address);
    } on InvalidAddressException catch (e) {
      emit(
        DesktopLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'That address is not valid.',
          ),
        ),
      );
    }
  }

  Future<void> _save(
    Emitter<DesktopLinkState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on StorageException catch (e) {
      emit(
        DesktopLinkState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Docket couldn't save that change.",
          ),
        ),
      );
    }
  }

  @override
  void onChange(Change<DesktopLinkState> change) {
    super.onChange(change);
    final next = change.nextState;
    if (next is! DesktopLinkSuccess) return;
    unawaited(
      _tray.update(
        status: trayStatusText(next.status),
        canDisconnect: next.status.phase == DesktopLinkPhase.connected,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _trayDisconnects.cancel();
    await _repo.stop();
    return super.close();
  }
}
