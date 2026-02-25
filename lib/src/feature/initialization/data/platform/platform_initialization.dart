import 'dart:io' as io;

import 'package:flutter/services.dart';
import 'package:ai_trainer/src/common/constant/system_overlay_styles.dart';

Future<void> $platformInitialization() =>
    io.Platform.isAndroid || io.Platform.isIOS ? _mobileInitialization() : _desktopInitialization();

Future<void> _mobileInitialization() async {
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyleWhenLight);
}

Future<void> _desktopInitialization() async {}

/// When completed — called after first frame from AppSystemUiOverlayConfig.
Future<void> $platformInitializationCompleted() =>
    io.Platform.isAndroid || io.Platform.isIOS ? _mobileInitializationCompleted() : _desktopInitializationCompleted();

Future<void> _mobileInitializationCompleted() async {
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );
}

Future<void> _desktopInitializationCompleted() async {}
