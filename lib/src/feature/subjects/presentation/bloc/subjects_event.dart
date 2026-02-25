part of 'subjects_bloc.dart';

@freezed
sealed class SubjectsEvent with _$SubjectsEvent {
  const factory SubjectsEvent.loadRequested() = _LoadRequestedEvent;
}
