import 'package:docket/core/theme/scene_colors.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/models/obs_settings_model/obs_settings_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';

/// What the phone has room for.
const int maxScenes = 12;
const int maxSources = 3;

/// The scenes the phone shows before it needs a swipe.
const int firstScenes = 4;

typedef ArrangedScene = ({ObsSceneModel scene, ScenePrefModel pref});

/// OBS's scenes in the chosen order, new ones at the end with looks of their
/// own.
List<ArrangedScene> arrangeScenes(
  List<ObsSceneModel> scenes,
  List<ScenePrefModel> prefs,
) {
  final byKey = {for (final scene in scenes) scene.key: scene};
  final arranged = <ArrangedScene>[
    for (final pref in prefs)
      if (byKey[pref.key] case final scene?) (scene: scene, pref: pref),
  ];
  final known = {for (final entry in arranged) entry.pref.key};
  var shown = arranged.where((entry) => entry.pref.shown).length;
  for (final (index, scene) in scenes.indexed) {
    if (known.contains(scene.key)) continue;
    final looks = index % SceneIcon.values.length;
    arranged.add((
      scene: scene,
      pref: ScenePrefModel(
        key: scene.key,
        icon: SceneIcon.values[looks],
        color: SceneColors.presets[looks % SceneColors.presets.length].$1,
        shown: shown++ < maxScenes,
      ),
    ));
  }
  return arranged;
}

/// [arranged] to be saved, keeping the looks of scenes that OBS does not list
/// at the moment, such as those of another scene collection.
List<ScenePrefModel> keptScenes(
  List<ArrangedScene> arranged,
  List<ScenePrefModel> prefs,
) {
  final listed = {for (final entry in arranged) entry.pref.key};
  return [
    for (final entry in arranged) entry.pref,
    for (final pref in prefs)
      if (!listed.contains(pref.key)) pref,
  ];
}

String sceneName(ArrangedScene entry) => entry.pref.name ?? entry.scene.name;

/// The picture and color of a sound or camera, guessed from what it is.
({SceneIcon icon, int color}) sourceLook(ObsSourceModel source) {
  final name = source.name.toLowerCase();
  bool named(List<String> words) => words.any(name.contains);
  return switch (source.kind) {
    ObsSourceKind.camera => (icon: SceneIcon.camera, color: SceneColors.blue),
    ObsSourceKind.microphone => (icon: SceneIcon.mic, color: SceneColors.slate),
    ObsSourceKind.audio when named(['music', 'spotify', 'song']) => (
      icon: SceneIcon.music,
      color: SceneColors.pink,
    ),
    ObsSourceKind.audio when named(['game', 'desktop']) => (
      icon: SceneIcon.gamepad,
      color: SceneColors.violet,
    ),
    ObsSourceKind.audio => (
      icon: SceneIcon.headphones,
      color: SceneColors.green,
    ),
  };
}

/// The sources that get their own buttons. Until somebody chooses, these are
/// the first ones that are not microphones, which the corner button covers.
List<ObsSourceModel> chosenSources(ObsModel obs, ObsSettingsModel settings) {
  final chosen = settings.sources;
  return obs.sources
      .where(
        (source) => chosen == null
            ? source.kind != ObsSourceKind.microphone
            : chosen.contains(source.key),
      )
      .take(maxSources)
      .toList();
}

/// Whether the password still has to be asked for. Once OBS has been reached,
/// being closed does not bring the setup back.
bool needsObsSetup(ObsModel obs, ObsSettingsModel settings) =>
    settings.password == null ||
    obs.phase == ObsPhase.refused ||
    obs.phase != ObsPhase.ready && settings.scenes.isEmpty;

/// One line about OBS for the settings.
String obsStatus(ObsModel obs, ObsSettingsModel settings) =>
    switch (obs.phase) {
      ObsPhase.refused => "OBS didn't accept the password",
      ObsPhase.ready => _connected(
        arrangeScenes(
          obs.scenes,
          settings.scenes,
        ).where((entry) => entry.pref.shown).length,
      ),
      ObsPhase.off || ObsPhase.closed => 'Waiting for OBS',
    };

String _connected(int scenes) =>
    'Connected, $scenes ${scenes == 1 ? 'scene' : 'scenes'} on your phone';

/// What the phone shows of OBS, or null while streaming is not set up.
/// [idOf] gives each scene and source a number to be asked for by.
StreamModel? buildStream(
  ObsModel obs,
  ObsSettingsModel settings,
  int Function(String key) idOf,
) {
  final phase = switch (obs.phase) {
    ObsPhase.off => null,
    ObsPhase.closed => StreamPhase.closed,
    ObsPhase.refused => StreamPhase.refused,
    ObsPhase.ready => StreamPhase.ready,
  };
  if (phase == null) return null;
  if (phase != StreamPhase.ready) {
    return StreamModel(phase: phase, timerEverywhere: settings.timerEverywhere);
  }
  VolumeChannelModel channel(ObsSourceModel source) => VolumeChannelModel(
    id: idOf(source.key),
    name: source.name,
    level: source.level,
    muted: !source.on,
  );
  final sounds = obs.sources.where(
    (source) => source.kind != ObsSourceKind.camera,
  );
  final microphone = sounds
      .where((source) => source.kind == ObsSourceKind.microphone)
      .firstOrNull;
  return StreamModel(
    phase: phase,
    live: obs.live,
    liveMs: obs.liveMs,
    recording: obs.recording,
    recordingMs: obs.recordingMs,
    clips: obs.clips,
    clipsSaved: obs.clipsSaved,
    kbps: obs.kbps,
    dropped: obs.live && obs.totalFrames > 0
        ? obs.skippedFrames / obs.totalFrames * 100
        : null,
    scenes: [
      for (final entry in arrangeScenes(
        obs.scenes,
        settings.scenes,
      ).where((entry) => entry.pref.shown).take(maxScenes))
        StreamSceneModel(
          id: idOf(entry.scene.key),
          name: sceneName(entry),
          icon: entry.pref.icon,
          color: entry.pref.color,
          active: entry.scene.name == obs.currentScene,
        ),
    ],
    sources: [
      for (final source in chosenSources(obs, settings))
        StreamSourceModel(
          id: idOf(source.key),
          name: source.name,
          icon: sourceLook(source).icon,
          color: sourceLook(source).color,
          on: source.on,
        ),
    ],
    microphone: microphone == null ? null : channel(microphone),
    audio: [
      for (final source in sounds)
        if (source != microphone) channel(source),
    ],
    timerEverywhere: settings.timerEverywhere,
  );
}
