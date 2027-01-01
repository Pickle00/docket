import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:nsd/nsd.dart' as nsd;

/// Lets the phone announce itself on the local network.
abstract interface class PhoneAnnouncer {
  /// Without a [name] only PCs that know [phoneId] can tell who this is.
  Future<void> announce({
    required String phoneId,
    required int port,
    String? name,
  });
  Future<void> stop();
}

/// Lets the PC hear phones on the local network.
abstract interface class PhoneFinder {
  Stream<List<DiscoveredPhoneModel>> get phones;
  Future<void> start();
  Future<void> stop();
}

const String _idKey = 'id';
const String _nameKey = 'name';

class NsdPhoneAnnouncer implements PhoneAnnouncer {
  nsd.Registration? _registration;

  @override
  Future<void> announce({
    required String phoneId,
    required int port,
    String? name,
  }) async {
    await stop();
    try {
      _registration = await nsd.register(
        nsd.Service(
          // A new name every time, so that PCs notice a phone that returned.
          name: 'docket-${LinkSecurity.hex(LinkSecurity.randomBytes(4))}',
          type: LinkProtocol.serviceType,
          port: port,
          txt: {
            _idKey: _text(phoneId),
            if (name != null) _nameKey: _text(name),
          },
        ),
      );
    } on nsd.NsdError catch (e) {
      throw NetworkException(e.message);
    }
  }

  @override
  Future<void> stop() async {
    final registration = _registration;
    _registration = null;
    if (registration == null) return;
    try {
      await nsd.unregister(registration);
    } on nsd.NsdError {
      // Already gone, for example after the network went away.
    }
  }

  Uint8List _text(String value) => Uint8List.fromList(utf8.encode(value));
}

class NsdPhoneFinder implements PhoneFinder {
  final StreamController<List<DiscoveredPhoneModel>> _controller =
      StreamController.broadcast();
  nsd.Discovery? _discovery;

  @override
  Stream<List<DiscoveredPhoneModel>> get phones => _controller.stream;

  @override
  Future<void> start() async {
    if (_discovery != null) return;
    try {
      final discovery = await nsd.startDiscovery(
        LinkProtocol.serviceType,
        ipLookupType: nsd.IpLookupType.v4,
      );
      _discovery = discovery;
      discovery.addListener(() => _publish(discovery));
      _publish(discovery);
    } on nsd.NsdError catch (e) {
      throw NetworkException(e.message);
    }
  }

  @override
  Future<void> stop() async {
    final discovery = _discovery;
    _discovery = null;
    if (discovery == null) return;
    try {
      await nsd.stopDiscovery(discovery);
    } on nsd.NsdError {
      // Already stopped by the system.
    }
  }

  void _publish(nsd.Discovery discovery) {
    // The newest announcement of a phone wins over one that is fading out.
    final byId = <String, DiscoveredPhoneModel>{};
    for (final service in discovery.services) {
      final phone = _toPhone(service);
      if (phone != null) byId[phone.id] = phone;
    }
    _controller.add(byId.values.toList(growable: false));
  }

  DiscoveredPhoneModel? _toPhone(nsd.Service service) {
    final id = _read(service, _idKey);
    final port = service.port;
    final addresses = [
      ...?service.addresses?.where((a) => a.type == InternetAddressType.IPv4),
    ];
    // Idle adapters, such as a VPN that is off, also report an address.
    final host =
        (addresses.where((a) => !a.isLinkLocal).firstOrNull ??
                addresses.firstOrNull)
            ?.address;
    if (id == null || id.isEmpty || port == null || host == null) return null;
    return DiscoveredPhoneModel(
      id: id,
      host: host,
      port: port,
      name: _read(service, _nameKey),
    );
  }

  String? _read(nsd.Service service, String key) {
    final bytes = service.txt?[key];
    return bytes == null ? null : utf8.decode(bytes, allowMalformed: true);
  }
}
