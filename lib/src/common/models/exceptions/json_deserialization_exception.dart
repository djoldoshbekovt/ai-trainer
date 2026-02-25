import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';

final class JsonDeserializationException extends AppException {
  JsonDeserializationException({
    required String message,
    this.fieldName,
    this.expectedType,
    this.actualSerializedValue,
    this.rawJson,
    this.cause,
  }) : super(message);

  final String? fieldName;
  final String? expectedType;
  final String? actualSerializedValue;
  final String? rawJson;
  final Object? cause;

  @override
  String toString() {
    final parts = <String>[
      'JsonDeserializationException: $message',
      if (fieldName != null) 'field: $fieldName',
      if (expectedType != null) 'expectedType: $expectedType',
      if (actualSerializedValue != null) 'actualSerializedValue: $actualSerializedValue',
    ];
    if (rawJson != null && rawJson!.length <= 500) {
      parts.add('rawJson: $rawJson');
    } else if (rawJson != null) {
      parts.add('rawJson: (${rawJson!.length} chars)');
    }
    return parts.join(', ');
  }

  @override
  Message toMessage({BuildContext? context}) =>
      ErrorMessage('Произошла ошибка при обработке данных сервера.', error: cause ?? this);
}
