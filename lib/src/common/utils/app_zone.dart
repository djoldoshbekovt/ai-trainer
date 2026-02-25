import 'dart:async';
import 'dart:io' show Platform;

import 'package:l/l.dart';

/// Catch all application errors and logs.
void appZone(Future<void> Function() fn) => l.capture<void>(
      () => runZonedGuarded<void>(() => fn(), l.e),
      LogOptions(
        messageFormatting: _messageFormatting,
        handlePrint: true,
        outputInRelease: false,
        printColors: !Platform.isIOS,
      ),
    );

/// Formats the log message.
Object _messageFormatting(LogMessage log) => '${_timeFormat(log.timestamp)} | ${log.message}';

/// Formats the time.
String _timeFormat(DateTime time) => '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
