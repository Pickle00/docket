/// The other device could not be reached or the connection broke.
class NetworkException implements Exception {
  const NetworkException(this.message);
  final String message;
  @override
  String toString() => 'NetworkException: $message';
}

/// The device answered with a certificate that differs from the paired one.
class IdentityChangedException implements Exception {
  const IdentityChangedException();
}

/// Keys or paired devices could not be read or saved.
class StorageException implements Exception {
  const StorageException(this.message);
  final String message;
  @override
  String toString() => 'StorageException: $message';
}

/// The typed address is not usable.
class InvalidAddressException implements Exception {
  const InvalidAddressException();
}

/// Windows refused to read or change the startup setting.
class StartupException implements Exception {
  const StartupException(this.message);
  final String message;
  @override
  String toString() => 'StartupException: $message';
}

/// Windows could not show the browser extension's folder or copy its key.
class ExtensionSetupException implements Exception {
  const ExtensionSetupException(this.message);
  final String message;
  @override
  String toString() => 'ExtensionSetupException: $message';
}

/// OBS did not accept the password.
class ObsPasswordException implements Exception {
  const ObsPasswordException();
}

/// OBS would not do what was asked.
class ObsRequestException implements Exception {
  const ObsRequestException(this.code);
  final int code;
  @override
  String toString() => 'ObsRequestException: $code';
}
