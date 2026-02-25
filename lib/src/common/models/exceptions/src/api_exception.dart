import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/models/response/api_error.dart';

sealed class ApiException extends AppException {
  ApiException({required this.error}) : super(error?.message ?? '');

  final ApiError? error;

  @override
  Message toMessage({BuildContext? context}) {
    if (error != null) {
      return error!.toMessage(context: context);
    }
    if (message.isNotEmpty) {
      return StringMessage(message);
    }
    return StringMessage(getDefaultMessage());
  }

  String getDefaultMessage() => 'Произошла непредвиденная ошибка.';
}

final class BadRequestException extends ApiException {
  BadRequestException._({required super.error});

  factory BadRequestException.spawn([ApiError? error]) => BadRequestException._(error: error);

  @override
  String getDefaultMessage() => 'Неверный запрос.';
}

final class ForbiddenException extends ApiException {
  ForbiddenException._({required super.error});

  factory ForbiddenException.spawn([ApiError? error]) => ForbiddenException._(error: error);

  @override
  String getDefaultMessage() => 'Недостаточно прав доступа.';
}

final class UnauthorizedException extends ApiException {
  UnauthorizedException._({required super.error});

  factory UnauthorizedException.spawn([ApiError? error]) => UnauthorizedException._(error: error);

  @override
  String getDefaultMessage() => 'Требуется авторизация.';
}

final class InternalServerErrorException extends ApiException {
  InternalServerErrorException._({required super.error});

  factory InternalServerErrorException.spawn([ApiError? error]) => InternalServerErrorException._(error: error);

  @override
  String getDefaultMessage() => 'Ошибка сервера. Попробуйте позже.';
}

final class TimeoutException extends ApiException {
  TimeoutException._({required super.error});

  factory TimeoutException.spawn([ApiError? error]) => TimeoutException._(error: error);

  @override
  String getDefaultMessage() => 'Превышено время ожидания. Попробуйте ещё раз.';
}

final class NotFoundException extends ApiException {
  NotFoundException._({required super.error});

  factory NotFoundException.spawn([ApiError? error]) => NotFoundException._(error: error);

  @override
  String getDefaultMessage() => 'Запрашиваемый объект не найден.';
}
