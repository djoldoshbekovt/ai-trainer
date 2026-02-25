import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_helper.dart';
import 'package:ai_trainer/i18n/strings.g.dart';

/// {@template app_error}
/// {@endtemplate}
class AppError extends StatelessWidget {
  /// {@macro app_error}
  const AppError({this.error, super.key});

  /// Error
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final String displayText;
    if (error == null) {
      displayText = t.core.unexpectedError;
    } else if (error is AppException) {
      displayText = (error! as AppException).toMessage().text;
    } else {
      displayText = t.core.unexpectedError;
    }
    return MaterialApp(
      title: t.core.appTitle,
      theme: lightThemeData,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(displayText, textScaler: TextScaler.noScaling, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
      builder: (context, child) => child!,
    );
  }
}
