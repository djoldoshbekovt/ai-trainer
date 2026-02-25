part of 'subjects_bloc.dart';

@freezed
abstract class SubjectsState with _$SubjectsState {
  const factory SubjectsState({
    @Default(RequestStatus<List<Subject>>.idle()) RequestStatus<List<Subject>> status,
    @Default(<Subject>[]) List<Subject> subjects,
    @Default(false) bool isFromCache,
  }) = _SubjectsState;
}
