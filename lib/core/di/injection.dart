import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/blocs/desk_place_bloc/desk_place_bloc.dart';
import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/blocs/display_settings_bloc/display_settings_bloc.dart';
import 'package:docket/blocs/music_settings_bloc/music_settings_bloc.dart';
import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/blocs/startup_bloc/startup_bloc.dart';
import 'package:docket/blocs/youtube_setup_bloc/youtube_setup_bloc.dart';
import 'package:docket/core/di/device_role.dart';
import 'package:docket/core/network/lrclib_client.dart';
import 'package:docket/core/network/phone_discovery.dart';
import 'package:docket/core/services/app_usage_service.dart';
import 'package:docket/core/services/browser_extension_service.dart';
import 'package:docket/core/services/desk_feed.dart';
import 'package:docket/core/services/device_name_service.dart';
import 'package:docket/core/services/now_playing_service.dart';
import 'package:docket/core/services/pc_monitor_service.dart';
import 'package:docket/core/services/phone_feed_service.dart';
import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/core/services/spotify_service.dart';
import 'package:docket/core/services/startup_service.dart';
import 'package:docket/core/services/stream_service.dart';
import 'package:docket/core/services/switched_player.dart';
import 'package:docket/core/services/tray_service.dart';
import 'package:docket/core/services/volume_service.dart';
import 'package:docket/core/services/youtube_music_service.dart';
import 'package:docket/core/storage/lyrics_cache.dart';
import 'package:docket/repositories/desk_feed_repo/desk_feed_repo.dart';
import 'package:docket/repositories/desk_place_repo/desk_place_repo.dart';
import 'package:docket/repositories/desktop_link_repo/desktop_link_repo.dart';
import 'package:docket/repositories/device_repo/device_repo.dart';
import 'package:docket/repositories/display_settings_repo/display_settings_repo.dart';
import 'package:docket/repositories/lyrics_repo/lyrics_repo.dart';
import 'package:docket/repositories/music_settings_repo/music_settings_repo.dart';
import 'package:docket/repositories/obs_repo/obs_repo.dart';
import 'package:docket/repositories/obs_settings_repo/obs_settings_repo.dart';
import 'package:docket/repositories/phone_link_repo/phone_link_repo.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

void configureDependencies(DeviceRole role) {
  sl
    ..registerLazySingleton<SecureStoreService>(
      () => DeviceSecureStoreService(prefix: 'docket_${role.name}_'),
    )
    ..registerLazySingleton(DeviceNameService.new)
    ..registerLazySingleton(() => DeviceRepo(store: sl(), names: sl()));
  switch (role) {
    case DeviceRole.phone:
      sl
        ..registerLazySingleton<PhoneAnnouncer>(NsdPhoneAnnouncer.new)
        ..registerLazySingleton(
          () => PhoneLinkRepo(devices: sl(), announcer: sl()),
        )
        ..registerFactory(() => PhoneLinkBloc(repo: sl()))
        ..registerLazySingleton<DeskFeed>(() => DeskFeedRepo(link: sl()))
        ..registerFactory(() => DeskBloc(feed: sl()))
        ..registerLazySingleton(() => DisplaySettingsRepo(store: sl()))
        ..registerFactory(() => DisplaySettingsBloc(repo: sl()))
        ..registerLazySingleton(() => DeskPlaceRepo(store: sl()))
        ..registerFactory(() => DeskPlaceBloc(repo: sl()));
    case DeviceRole.desktop:
      sl
        ..registerLazySingleton<PhoneFinder>(NsdPhoneFinder.new)
        ..registerLazySingleton(
          () => DesktopLinkRepo(devices: sl(), finder: sl()),
        )
        ..registerLazySingleton(StartupService.new)
        ..registerLazySingleton(TrayService.new)
        ..registerFactory(() => DesktopLinkBloc(repo: sl(), tray: sl()))
        ..registerFactory(() => StartupBloc(startup: sl()));
      _configureDeskFeed();
  }
}

/// What the PC reads and sends to a connected phone.
void _configureDeskFeed() {
  sl
    ..registerLazySingleton(() => MusicSettingsRepo(store: sl()))
    ..registerFactory(() => MusicSettingsBloc(repo: sl(), youtube: sl()))
    ..registerLazySingleton(PcMonitorService.new)
    ..registerLazySingleton(VolumeService.new)
    ..registerLazySingleton(AppUsageService.new)
    ..registerLazySingleton(SpotifyService.new)
    ..registerLazySingleton(
      () => YoutubeMusicService(
        key: sl<MusicSettingsRepo>().watch().map(
          (settings) => settings.youtubeKey,
        ),
      )..start(),
    )
    ..registerLazySingleton(BrowserExtensionService.new)
    ..registerFactory(
      () => YoutubeSetupBloc(repo: sl(), youtube: sl(), extension: sl()),
    )
    ..registerLazySingleton(
      () => NowPlayingService(
        players: [
          SwitchedPlayer(
            player: sl<SpotifyService>(),
            enabled: sl<MusicSettingsRepo>().watch().map(
              (settings) => settings.spotify,
            ),
          ),
          sl<YoutubeMusicService>(),
        ],
      ),
    )
    ..registerLazySingleton(LrclibClient.new)
    ..registerLazySingleton(LyricsCache.new)
    ..registerLazySingleton(() => LyricsRepo(client: sl(), cache: sl()))
    ..registerLazySingleton(() => ObsSettingsRepo(store: sl()))
    ..registerLazySingleton(
      () => ObsRepo(
        password: sl<ObsSettingsRepo>().watch().map(
          (settings) => settings.password,
        ),
      ),
    )
    ..registerLazySingleton(() => StreamService(obs: sl(), settings: sl()))
    ..registerFactory(() => StreamSettingsBloc(repo: sl(), obs: sl()))
    ..registerLazySingleton<DeskFeed>(
      () => PhoneFeedService(
        link: sl(),
        monitor: sl(),
        music: sl(),
        lyrics: sl(),
        volume: sl(),
        appUsage: sl(),
        stream: sl(),
      ),
    )
    ..registerFactory(() => DeskBloc(feed: sl()));
}
