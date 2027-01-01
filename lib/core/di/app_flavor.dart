import 'package:flutter/services.dart';

/// Whether this is the dev copy, which installs beside the real one.
///
/// Android and iOS are told with `--flavor dev`. Flutter has no flavours on
/// Windows, so there it is `--dart-define=DOCKET_FLAVOR=dev`, which
/// windows/CMakeLists.txt reads too.
const bool isDevFlavor =
    appFlavor == 'dev' || String.fromEnvironment('DOCKET_FLAVOR') == 'dev';

const String appName = isDevFlavor ? 'Docket Dev' : 'Docket';
