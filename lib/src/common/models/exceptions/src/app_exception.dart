import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';

abstract base class AppException implements Exception, MessageConverter {
  AppException([this.message = '']);

  final String message;

  @override
  String toString() {
    if (message.isEmpty) return 'App exception';
    return message;
  }

  @override
  Message toMessage({BuildContext? context});
}

final class UnknownException extends AppException {
  UnknownException(super.message, {this.error, this.st});

  factory UnknownException.spawn([Object? error, StackTrace? st]) => UnknownException('', error: error, st: st);

  final Object? error;
  final StackTrace? st;

  @override
  Message toMessage({BuildContext? context}) {
    const fallback = 'Произошла непредвиденная ошибка.';
    return ErrorMessage(message.isNotEmpty ? message : fallback, error: error, stackTrace: st);
  }
}

final class ConnectionException extends AppException {
  ConnectionException(super.message);

  factory ConnectionException.spawn() => ConnectionException('');

  @override
  Message toMessage({BuildContext? context}) {
    const fallback = 'Нет подключения к интернету.';
    return StringMessage(message.isNotEmpty ? message : fallback);
  }
}

final class AppExceptionImpl extends AppException {
  AppExceptionImpl(super.message, {this.error, this.st, this.statusCode});

  factory AppExceptionImpl.spawn([Object? error, StackTrace? st]) => AppExceptionImpl('', error: error, st: st);

  final Object? error;
  final StackTrace? st;
  final int? statusCode;

  @override
  Message toMessage({BuildContext? context}) {
    const fallback = 'Произошла непредвиденная ошибка.';
    return ErrorMessage(message.isNotEmpty ? message : fallback, error: error, stackTrace: st);
  }
}
