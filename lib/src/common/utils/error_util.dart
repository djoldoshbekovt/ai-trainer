// ignore_for_file: avoid_classes_with_only_static_members

import 'dart:async';

import 'package:l/l.dart';
import 'package:ai_trainer/src/common/utils/platform/error_util_vm.dart';

/// Error util.
abstract final class ErrorUtil {
  /// Log the error to the console.
  static Future<void> logError(Object exception, StackTrace stackTrace, {String? hint, bool fatal = false}) async {
    unawaited($captureException(exception, stackTrace, hint, fatal));
    try {
      if (exception is String) {
        return await logMessage(exception, stackTrace: stackTrace, hint: hint, warning: true);
      }
      l.e(exception, stackTrace);
    } on Object catch (error, stackTrace) {
      l.e('Error while logging error "$error" inside ErrorUtil.logError', stackTrace);
    }
  }

  /// Logs a message to the console.
  static Future<void> logMessage(String message, {StackTrace? stackTrace, String? hint, bool warning = false}) async {
    try {
      l.e(message, stackTrace ?? StackTrace.current);
      unawaited($captureMessage(message, stackTrace, hint, warning));
    } on Object catch (error, stackTrace) {
      l.e('Error while logging error "$error" inside ErrorUtil.logMessage', stackTrace);
    }
  }

  /// Rethrows the error with the stack trace.
  static Never throwWithStackTrace(Object error, StackTrace stackTrace) => Error.throwWithStackTrace(error, stackTrace);
}
