import 'dart:io';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/link_protocol.dart';

/// Names come from other devices, so they are shortened and stripped of
/// characters that could disturb the text around them.
String cleanDeviceName(String? raw, {required String fallback}) {
  final cleaned = (raw ?? '')
      .replaceAll(RegExp(r'[\p{C}\p{Zl}\p{Zp}]', unicode: true), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (cleaned.isEmpty) return fallback;
  final characters = cleaned.runes;
  return characters.length <= LinkProtocol.maxNameLength
      ? cleaned
      : String.fromCharCodes(characters.take(LinkProtocol.maxNameLength));
}

/// Reads "192.168.1.24" or "192.168.1.24:47801".
({String host, int port}) parsePhoneAddress(String input) {
  final parts = input.trim().split(':');
  final address = InternetAddress.tryParse(parts.first);
  final port = parts.length == 2
      ? int.tryParse(parts[1])
      : LinkProtocol.defaultPort;
  if (parts.length > 2 ||
      address == null ||
      address.type != InternetAddressType.IPv4 ||
      port == null ||
      port < 1 ||
      port > 65535) {
    throw const InvalidAddressException();
  }
  return (host: address.address, port: port);
}

bool isPhoneAddress(String input) {
  try {
    parsePhoneAddress(input);
    return true;
  } on InvalidAddressException {
    return false;
  }
}

String formatPhoneAddress(String host, int port) =>
    port == LinkProtocol.defaultPort ? host : '$host:$port';

/// Shows a pairing number in two groups, which are easier to compare.
String formatPairingCode(String code) =>
    code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;

/// IPv4 addresses of this device on its local networks.
Future<List<String>> localAddresses() async {
  final List<NetworkInterface> interfaces;
  try {
    interfaces = await NetworkInterface.list(type: InternetAddressType.IPv4);
  } on SocketException {
    return const [];
  }
  return [
    for (final interface in interfaces)
      for (final address in interface.addresses)
        if (!address.isLinkLocal) address.address,
  ]..sort();
}
