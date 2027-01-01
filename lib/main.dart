import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/blocs/desk_place_bloc/desk_place_bloc.dart';
import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/blocs/display_settings_bloc/display_settings_bloc.dart';
import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/di/app_flavor.dart';
import 'package:docket/core/di/device_role.dart';
import 'package:docket/core/di/injection.dart';
import 'package:docket/core/router/app_router.dart';
import 'package:docket/core/services/tray_service.dart';
import 'package:docket/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final role = DeviceRole.detect();
  configureDependencies(role);
  if (role == DeviceRole.phone) await _prepareDeskDisplay();
  runApp(DocketApp(role: role));
}

/// The phone lies on its side and stays on while Docket is open.
Future<void> _prepareDeskDisplay() async {
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await WakelockPlus.enable();
}

class DocketApp extends StatefulWidget {
  const DocketApp({required this.role, super.key});

  final DeviceRole role;

  @override
  State<DocketApp> createState() => _DocketAppState();
}

class _DocketAppState extends State<DocketApp> {
  late final GoRouter _router = createAppRouter(widget.role);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = MaterialApp.router(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
    return switch (widget.role) {
      DeviceRole.phone => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                sl<PhoneLinkBloc>()..add(const PhoneLinkEvent.started()),
          ),
          BlocProvider(
            lazy: false,
            create: (_) => sl<DeskBloc>()..add(const DeskEvent.started()),
          ),
          BlocProvider(
            create: (_) =>
                sl<DisplaySettingsBloc>()
                  ..add(const DisplaySettingsEvent.started()),
          ),
          // Read at once, so that it is there when the display comes up.
          BlocProvider(
            lazy: false,
            create: (_) =>
                sl<DeskPlaceBloc>()..add(const DeskPlaceEvent.started()),
          ),
        ],
        child: app,
      ),
      DeviceRole.desktop => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                sl<DesktopLinkBloc>()..add(const DesktopLinkEvent.started()),
          ),
          // Made at once: the PC sends while its window is still closed.
          BlocProvider(
            lazy: false,
            create: (_) => sl<DeskBloc>()..add(const DeskEvent.started()),
          ),
        ],
        // Animations would keep drawing in a window that nobody can see.
        child: ValueListenableBuilder(
          valueListenable: sl<TrayService>().windowVisible,
          builder: (_, visible, child) =>
              TickerMode(enabled: visible, child: child!),
          child: app,
        ),
      ),
    };
  }
}
