import 'package:docket/screens/settings_screen/widgets/music_setting.dart';
import 'package:docket/screens/settings_screen/widgets/paired_phones_setting.dart';
import 'package:docket/screens/settings_screen/widgets/settings_group.dart';
import 'package:docket/screens/settings_screen/widgets/startup_setting.dart';
import 'package:docket/screens/settings_screen/widgets/streaming_setting.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const SubPage(
    title: 'Settings',
    child: Column(
      children: [
        SettingsGroup(title: 'This PC', child: StartupSetting()),
        SettingsGroup(title: 'Music', child: MusicSetting()),
        SettingsGroup(title: 'Streaming', child: StreamingSetting()),
        SettingsGroup(title: 'Phones', child: PairedPhonesSetting()),
      ],
    ),
  );
}
