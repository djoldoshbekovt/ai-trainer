import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';

part 'api_error.g.dart';

@JsonSerializable()
class ApiError extends Equatable implements MessageConverter {
  const ApiError({required this.message, required this.statusCode, this.error});

  factory ApiError.fromJson(Map<String, dynamic> json) => _$ApiErrorFromJson(json);
  Map<String, dynamic> toJson() => _$ApiErrorToJson(this);

  @JsonKey(name: 'statusCode')
  final int statusCode;
  final String? error;
  final String? message;

  @override
  List<Object?> get props => [statusCode, message, error];

  @override
  Message toMessage({BuildContext? context}) => ApiErrorMessage(message ?? '', statusCode: statusCode, error: error);
}
