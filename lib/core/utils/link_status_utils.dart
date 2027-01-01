import 'package:docket/core/di/app_flavor.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';

/// Text for a problem on the desktop. Every line says what to do next.
String desktopProblemText(DesktopLinkProblem problem, String? phoneName) {
  final phone = phoneName ?? 'The phone';
  return switch (problem) {
    DesktopLinkProblem.unreachable =>
      "$phone can't be reached. Check that Docket is open and on this Wi-Fi.",
    DesktopLinkProblem.notVisible =>
      'Turn on Visible to PCs on the phone, then connect again.',
    DesktopLinkProblem.busy =>
      '$phone is connected to another PC. Disconnect it there first.',
    DesktopLinkProblem.pairingFailed =>
      "Pairing didn't finish. Connect again to get a new number.",
    DesktopLinkProblem.forgotten =>
      '$phone no longer knows this PC. Turn on Visible to PCs to pair again.',
    DesktopLinkProblem.versionMismatch =>
      'The phone uses another version of Docket. Update both apps.',
  };
}

/// The one line shown with the icon next to the clock.
String trayStatusText(DesktopLinkStatusModel status) {
  final phone = status.phoneName ?? 'Phone';
  return switch (status.phase) {
    DesktopLinkPhase.finding => '$appName: no phone connected',
    DesktopLinkPhase.connecting ||
    DesktopLinkPhase.comparing => '$phone: connecting',
    DesktopLinkPhase.connected => '$phone: connected',
    DesktopLinkPhase.reconnecting => '$phone: waiting to reconnect',
    DesktopLinkPhase.identityChanged => '$phone: needs pairing again',
  };
}

/// Phones worth listing: visible ones, and hidden ones this PC knows.
List<({DiscoveredPhoneModel phone, String name, bool paired})> listedPhones(
  DesktopLinkStatusModel status,
) => [
  for (final phone in status.nearby)
    if (status.pairedPhones.where((p) => p.id == phone.id).firstOrNull
        case final known?)
      (phone: phone, name: known.name, paired: true)
    else if (phone.name case final name?)
      (phone: phone, name: name, paired: false),
];
