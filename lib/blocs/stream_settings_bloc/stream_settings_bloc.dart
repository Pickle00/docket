import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/models/obs_settings_model/obs_settings_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/repositories/obs_repo/obs_repo.dart';
import 'package:docket/repositories/obs_settings_repo/obs_settings_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stream_settings_bloc.freezed.dart';
part 'stream_settings_event.dart';
part 'stream_settings_state.dart';

/// How OBS is set up, and how its scenes look on the phone.
class StreamSettingsBloc
    extends Bloc<StreamSettingsEvent, StreamSettingsState> {
  StreamSettingsBloc({required ObsSettingsRepo repo, required ObsRepo obs})
    : _repo = repo,
      _obs = obs,
      super(const StreamSettingsState.initial()) {
    on<StreamSettingsStarted>(_onStarted);
    on<ObsPasswordSubmitted>(_onPasswordSubmitted);
    on<ObsDisconnected>(
      (_, emit) => _change(emit, (s) => s.settings.copyWith(password: null)),
    );
    on<ObsScenesFound>((_, emit) => _changeScenes(emit, (scenes) => scenes));
    on<ObsSceneMoved>(
      (event, emit) => _changeScenes(emit, (scenes) {
        final moved = scenes.removeAt(event.from);
        return scenes..insert(event.to, moved);
      }),
    );
    on<ObsSceneShown>(
      (event, emit) => _changeScene(
        emit,
        event.key,
        (pref) => pref.copyWith(shown: event.shown),
      ),
    );
    on<ObsSceneEdited>(
      (event, emit) => _changeScene(
        emit,
        event.key,
        (pref) => pref.copyWith(
          name: event.name,
          icon: event.icon,
          color: event.color,
        ),
      ),
    );
    on<ObsSourceChosen>(_onSourceChosen);
    on<ObsTimerToggled>(
      (event, emit) => _change(
        emit,
        (s) => s.settings.copyWith(timerEverywhere: event.enabled),
      ),
    );
    on<ObsRefreshed>((_, _) => _obs.refresh());
  }

  final ObsSettingsRepo _repo;
  final ObsRepo _obs;

  Future<void> _onStarted(
    StreamSettingsStarted event,
    Emitter<StreamSettingsState> emit,
  ) async {
    emit(const StreamSettingsState.loading());
    try {
      final settings = await _repo.load();
      emit(
        StreamSettingsState.success(
          obs: ObsModel(
            phase: settings.password == null ? ObsPhase.off : ObsPhase.closed,
          ),
          settings: settings,
        ),
      );
    } on StorageException catch (e) {
      emit(
        StreamSettingsState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Couldn't read the OBS settings.",
          ),
        ),
      );
      return;
    }
    await Future.wait([
      emit.forEach(
        _repo.watch(),
        onData: (settings) {
          final state = this.state;
          return state is StreamSettingsSuccess
              ? state.copyWith(settings: settings)
              : state;
        },
      ),
      emit.forEach(_obs.watch(), onData: _onObs),
    ]);
  }

  StreamSettingsState _onObs(ObsModel obs) {
    final state = this.state;
    if (state is! StreamSettingsSuccess) return state;
    final saved = {for (final pref in state.settings.scenes) pref.key};
    if (obs.scenes.any((scene) => !saved.contains(scene.key))) {
      add(const StreamSettingsEvent.scenesFound());
    }
    return state.copyWith(obs: obs);
  }

  Future<void> _onPasswordSubmitted(
    ObsPasswordSubmitted event,
    Emitter<StreamSettingsState> emit,
  ) async {
    final password = event.password.trim();
    if (password.isEmpty) return;
    await _change(emit, (s) => s.settings.copyWith(password: password));
    // The same password is tried again, in case it was changed in OBS.
    await _obs.refresh();
  }

  Future<void> _onSourceChosen(
    ObsSourceChosen event,
    Emitter<StreamSettingsState> emit,
  ) => _change(emit, (s) {
    final chosen = [
      for (final source in chosenSources(s.obs, s.settings)) source.key,
    ]..remove(event.key);
    if (event.chosen && chosen.length < maxSources) chosen.add(event.key);
    return s.settings.copyWith(sources: chosen);
  });

  Future<void> _changeScene(
    Emitter<StreamSettingsState> emit,
    String key,
    ScenePrefModel Function(ScenePrefModel pref) change,
  ) => _changeScenes(
    emit,
    (scenes) => [
      for (final entry in scenes)
        entry.pref.key == key
            ? (scene: entry.scene, pref: change(entry.pref))
            : entry,
    ],
  );

  Future<void> _changeScenes(
    Emitter<StreamSettingsState> emit,
    List<ArrangedScene> Function(List<ArrangedScene> scenes) change,
  ) => _change(emit, (s) {
    final arranged = arrangeScenes(s.obs.scenes, s.settings.scenes);
    return s.settings.copyWith(
      scenes: keptScenes(change(arranged), s.settings.scenes),
    );
  });

  /// Shown at once and then saved, so that the next change builds on this one.
  Future<void> _change(
    Emitter<StreamSettingsState> emit,
    ObsSettingsModel Function(StreamSettingsSuccess state) change,
  ) async {
    final state = this.state;
    if (state is! StreamSettingsSuccess) return;
    final settings = change(state);
    if (settings == state.settings) return;
    emit(state.copyWith(settings: settings, problem: null));
    try {
      await _repo.save(settings);
    } on StorageException catch (e) {
      emit(
        state.copyWith(
          problem: ErrorHandler.formatError(
            e,
            customMessage: "Couldn't save the OBS settings.",
          ),
        ),
      );
    }
  }
}
