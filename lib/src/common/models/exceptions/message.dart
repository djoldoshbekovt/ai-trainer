import 'package:flutter/material.dart';

abstract interface class Message {
  String get text;
  bool get empty;
}

abstract interface class MessageConverter {
  Message toMessage({BuildContext? context});
}

sealed class TypedMessage<T extends Object> implements Message {
  const TypedMessage(this._data);

  final T _data;

  @override
  String get text => _data.toString();

  @override
  bool get empty => text.isEmpty;
}

class StringMessage extends TypedMessage<String> {
  const StringMessage(super._data);

  @override
  bool get empty => text.isEmpty;
}

class ErrorMessage extends StringMessage {
  ErrorMessage(super.text, {required this.error, this.stackTrace});

  final Object? error;
  final StackTrace? stackTrace;
}

class ApiErrorMessage extends StringMessage {
  ApiErrorMessage(super.text, {required this.statusCode, this.error});

  final int statusCode;
  final String? error;
}
