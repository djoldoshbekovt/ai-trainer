import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';

part 'request_status.freezed.dart';

@freezed
sealed class RequestStatus<T extends Object> with _$RequestStatus<T> {
  const RequestStatus._();
  const factory RequestStatus.idle() = IdleRequestStatus<T>;
  const factory RequestStatus.loading([Object? param]) = LoadingRequestStatus<T>;
  const factory RequestStatus.doneTrigger([T? data]) = DoneTriggerRequestStatus<T>;
  const factory RequestStatus.done([T? data]) = DoneRequestStatus<T>;
  const factory RequestStatus.doneRequired(T data) = DoneRequiredRequestStatus<T>;
  const factory RequestStatus.failTrigger(Message message) = FailTriggerRequestStatus<T>;
  const factory RequestStatus.fail(Message message) = FailRequestStatus<T>;

  bool get isLoading => this is LoadingRequestStatus;

  bool isLoadingWithParam(Object? param) => switch (this) {
    LoadingRequestStatus(param: final p) => p == param,
    _ => false,
  };

  T? get data => switch (this) {
    DoneRequestStatus(data: final d) => d,
    DoneTriggerRequestStatus(data: final d) => d,
    DoneRequiredRequestStatus(data: final d) => d,
    _ => null,
  };

  bool get isFailure => this is FailRequestStatus || isFailureTriggered;

  bool get isFailureTriggered => this is FailTriggerRequestStatus;
  bool get isDoneTriggered => this is DoneTriggerRequestStatus;

  bool get isAnyTriggered => isDoneTriggered || isFailureTriggered;

  bool get isDone => this is DoneRequestStatus;

  Message? get message => switch (this) {
    FailTriggerRequestStatus(message: final m) => m,
    FailRequestStatus(message: final m) => m,
    _ => null,
  };
}
