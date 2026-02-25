import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:ai_trainer/src/common/models/dependencies.dart';
import 'package:ai_trainer/src/common/utils/error_util.dart';
import 'package:ai_trainer/src/feature/initialization/data/initialize_dependencies.dart';

/// Ephemerally initializes the app and prepares it for use.
Future<Dependencies>? _$initializeApp;

/// Initializes the app and prepares it for use.
Future<Dependencies> $initializeApp({
  void Function(int progress, String message)? onProgress,
  FutureOr<void> Function(Dependencies dependencies)? onSuccess,
  void Function(Object error, StackTrace stackTrace)? onError,
}) => _$initializeApp ??= Future<Dependencies>(() async {
  WidgetsBinding? binding;
  try {
    binding = WidgetsFlutterBinding.ensureInitialized()..deferFirstFrame();
    _catchExceptions();
    final dependencies = await $initializeDependencies(onProgress: onProgress).timeout(const Duration(minutes: 7));
    await onSuccess?.call(dependencies);
    return dependencies;
  } on Object catch (error, stackTrace) {
    onError?.call(error, stackTrace);
    unawaited(ErrorUtil.logError(error, stackTrace, hint: 'Failed to initialize app'));
    rethrow;
  } finally {
    binding?.addPostFrameCallback((_) {
      binding?.allowFirstFrame();
    });
    _$initializeApp = null;
  }
});

/// Resets the app's state to its initial state.
@visibleForTesting
Future<void> $resetApp(Dependencies dependencies) async {}

/// Disposes the app and releases all resources.
@visibleForTesting
Future<void> $disposeApp(Dependencies dependencies) async {}

void _catchExceptions() {
  try {
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      unawaited(ErrorUtil.logError(error, stackTrace, hint: 'ROOT ERROR\r\n${Error.safeToString(error)}'));
      return true;
    };

    final sourceFlutterError = FlutterError.onError;
    FlutterError.onError = (final details) {
      unawaited(
        ErrorUtil.logError(details.exception, details.stack ?? StackTrace.current, hint: 'FLUTTER ERROR\r\n$details'),
      );
      sourceFlutterError?.call(details);
    };
  } on Object catch (error, stackTrace) {
    unawaited(ErrorUtil.logError(error, stackTrace));
  }
}
