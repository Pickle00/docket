import 'package:docket/blocs/music_settings_bloc/music_settings_bloc.dart';
import 'package:docket/blocs/startup_bloc/startup_bloc.dart';
import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/blocs/youtube_setup_bloc/youtube_setup_bloc.dart';
import 'package:docket/core/di/device_role.dart';
import 'package:docket/core/di/injection.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/screens/add_phone_screen/add_phone_screen.dart';
import 'package:docket/screens/desktop_link_screen/desktop_link_screen.dart';
import 'package:docket/screens/edit_scene_screen/edit_scene_screen.dart';
import 'package:docket/screens/obs_screen/obs_screen.dart';
import 'package:docket/screens/paired_pcs_screen/paired_pcs_screen.dart';
import 'package:docket/screens/phone_link_screen/phone_link_screen.dart';
import 'package:docket/screens/phone_settings_screen/phone_settings_screen.dart';
import 'package:docket/screens/settings_screen/settings_screen.dart';
import 'package:docket/screens/youtube_setup_screen/youtube_setup_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Each device only gets the pages of its own role.
GoRouter createAppRouter(DeviceRole role) => switch (role) {
  DeviceRole.desktop => GoRouter(
    initialLocation: AppRoutes.desktopLink,
    routes: [
      GoRoute(
        path: AppRoutes.desktopLink,
        builder: (_, _) => const DesktopLinkScreen(),
      ),
      GoRoute(
        path: AppRoutes.addPhone,
        builder: (_, _) => const AddPhoneScreen(),
      ),
      GoRoute(
        path: AppRoutes.youtubeSetup,
        builder: (_, _) => BlocProvider(
          create: (_) =>
              sl<YoutubeSetupBloc>()..add(const YoutubeSetupEvent.started()),
          child: const YoutubeSetupScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.obs,
        builder: (_, _) => _withStream(const ObsScreen()),
      ),
      GoRoute(
        path: AppRoutes.obsScene,
        builder: (_, state) =>
            _withStream(EditSceneScreen(sceneKey: state.extra! as String)),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, _) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  sl<StartupBloc>()..add(const StartupEvent.started()),
            ),
            BlocProvider(
              create: (_) =>
                  sl<MusicSettingsBloc>()
                    ..add(const MusicSettingsEvent.started()),
            ),
            BlocProvider(create: (_) => _streamBloc()),
          ],
          child: const SettingsScreen(),
        ),
      ),
    ],
  ),
  DeviceRole.phone => GoRouter(
    initialLocation: AppRoutes.phoneLink,
    routes: [
      GoRoute(
        path: AppRoutes.phoneLink,
        builder: (_, _) => const PhoneLinkScreen(),
      ),
      GoRoute(
        path: AppRoutes.phoneSettings,
        builder: (_, _) => const PhoneSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.pairedPcs,
        builder: (_, _) => const PairedPcsScreen(),
      ),
    ],
  ),
};

StreamSettingsBloc _streamBloc() =>
    sl<StreamSettingsBloc>()..add(const StreamSettingsEvent.started());

Widget _withStream(Widget screen) =>
    BlocProvider(create: (_) => _streamBloc(), child: screen);
