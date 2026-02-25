import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/models/status/request_status.dart';
import 'package:ai_trainer/src/feature/subjects/domain/repositories/subjects_repository.dart';
import 'package:ai_trainer/src/feature/subjects/domain/subject.dart';

part 'subjects_bloc.freezed.dart';
part 'subjects_event.dart';
part 'subjects_state.dart';

class SubjectsBloc extends Bloc<SubjectsEvent, SubjectsState> {
  SubjectsBloc(this._repository) : super(const SubjectsState()) {
    on<SubjectsEvent>(
      (event, emit) => switch (event) {
        _LoadRequestedEvent() => _onLoadRequested(event, emit),
      },
    );
  }

  final SubjectsRepository _repository;

  FutureOr<void> _onLoadRequested(_LoadRequestedEvent event, Emitter<SubjectsState> emit) async {
    try {
      emit(state.copyWith(status: const RequestStatus<List<Subject>>.loading()));
      final result = await _repository.fetchSubjects();
      emit(
        state.copyWith(
          subjects: result.subjects,
          status: RequestStatus<List<Subject>>.done(result.subjects),
          isFromCache: result.isFromCache,
        ),
      );
    } on AppException catch (e) {
      final message = e.toMessage();
      emit(state.copyWith(status: RequestStatus<List<Subject>>.fail(message)));
    } on Object catch (e, st) {
      final message = UnknownException.spawn(e, st).toMessage();
      emit(state.copyWith(status: RequestStatus<List<Subject>>.fail(message)));
    }
  }
}
