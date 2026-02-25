import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/widget/app_error.dart' deferred as app_error;
import 'package:ai_trainer/src/common/utils/app_zone.dart';
import 'package:ai_trainer/src/common/utils/error_util.dart';
import 'package:ai_trainer/src/feature/app/widgets/root_context.dart';
import 'package:ai_trainer/src/feature/initialization/data/initialization.dart' deferred as initialization;
import 'package:ai_trainer/src/feature/initialization/widget/splash_screen.dart';

void main() => appZone(() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.useDeviceLocaleSync();

  final initializationProgress = ValueNotifier<({int progress, String message})>((progress: 0, message: ''));

  runApp(TranslationProvider(child: SplashScreen(progress: initializationProgress)));

  await initialization.loadLibrary();
  unawaited(
    initialization.$initializeApp(
      onProgress: (progress, message) => initializationProgress.value = (progress: progress, message: message),
      onSuccess: (dependencies) => runApp(
        TranslationProvider(
          child: dependencies.inject(child: RootContext(dependencies: dependencies)),
        ),
      ),
      onError: (error, stackTrace) async {
        await app_error.loadLibrary();
        runApp(TranslationProvider(child: app_error.AppError(error: error)));
        unawaited(ErrorUtil.logError(error, stackTrace));
      },
    ),
  );
});
