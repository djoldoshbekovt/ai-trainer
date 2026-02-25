import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ai_trainer/src/common/constant/duration_constants.dart';
import 'package:ai_trainer/src/common/models/exceptions/message.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/models/status/request_status.dart';
import 'package:ai_trainer/src/feature/quiz/domain/question.dart';
import 'package:ai_trainer/src/feature/quiz/domain/repositories/quiz_repository.dart';

part 'quiz_bloc.freezed.dart';
part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  QuizBloc({
    required QuizRepository repository,
    required String subjectId,
  })  : _repository = repository,
        _subjectId = subjectId,
        super(const QuizState()) {
    on<QuizEvent>(
      (event, emit) => switch (event) {
        QuizLoadRequested() => _onLoadRequested(event, emit),
        QuizAnswerSelected() => _onAnswerSelected(event, emit),
        QuizHintRequested() => _onHintRequested(event, emit),
      },
    );
  }

  final QuizRepository _repository;
  final String _subjectId;

  Future<void> _onLoadRequested(QuizLoadRequested event, Emitter<QuizState> emit) async {
    emit(
      state.copyWith(
        status: const RequestStatus<List<Question>>.loading(),
        isFromCache: false,
        correctCount: 0,
        hintStatus: const RequestStatus<String>.idle(),
      ),
    );
    try {
      final result = await _repository.loadQuiz(subjectId: _subjectId);
      emit(
        state.copyWith(
          status: RequestStatus<List<Question>>.done(result.questions),
          questions: result.questions,
          currentIndex: result.currentIndex,
          selectedOptionIndex: null,
          isLastAnswerCorrect: null,
          isCompleted: false,
          isFromCache: result.isFromCache,
          correctCount: 0,
          hintStatus: const RequestStatus<String>.idle(),
        ),
      );
    } on AppException catch (e) {
      _emitLoadFailed(emit, e.toMessage());
    } on Object catch (e, st) {
      _emitLoadFailed(emit, UnknownException.spawn(e, st).toMessage());
    }
  }

  void _emitLoadFailed(Emitter<QuizState> emit, Message message) {
    emit(
      state.copyWith(
        status: RequestStatus<List<Question>>.fail(message),
        questions: const <Question>[],
        currentIndex: 0,
        selectedOptionIndex: null,
        isLastAnswerCorrect: null,
        isCompleted: false,
        hintStatus: const RequestStatus<String>.idle(),
      ),
    );
  }

  Future<void> _onAnswerSelected(QuizAnswerSelected event, Emitter<QuizState> emit) async {
    final currentQuestion = state.currentQuestion;
    if (currentQuestion == null ||
        state.isCompleted ||
        state.status.isLoading ||
        state.selectedOptionIndex != null) {
      return;
    }

    final optionIndex = event.optionIndex;
    final isCorrect = optionIndex == currentQuestion.correctIndex;
    final currentIndex = state.currentIndex;
    final totalQuestions = state.questions.length;
    final previousCorrectCount = state.correctCount;

    emit(
      state.copyWith(
        selectedOptionIndex: optionIndex,
        isLastAnswerCorrect: isCorrect,
      ),
    );

    await Future<void>.delayed(DurationConstants.answerTransitionDelay);

    final updatedCorrectCount = previousCorrectCount + (isCorrect ? 1 : 0);

    final nextIndex = currentIndex + 1;
    if (nextIndex >= totalQuestions) {
      await _repository.clearProgress(subjectId: _subjectId);
      emit(
        state.copyWith(
          currentIndex: currentIndex,
          selectedOptionIndex: null,
          isLastAnswerCorrect: null,
          isCompleted: true,
          correctCount: updatedCorrectCount,
          hintStatus: const RequestStatus<String>.idle(),
        ),
      );
      return;
    }

    await _repository.saveProgress(subjectId: _subjectId, currentIndex: nextIndex);
    emit(
      state.copyWith(
        currentIndex: nextIndex,
        selectedOptionIndex: null,
        isLastAnswerCorrect: null,
        correctCount: updatedCorrectCount,
        hintStatus: const RequestStatus<String>.idle(),
      ),
    );
  }

  Future<void> _onHintRequested(QuizHintRequested event, Emitter<QuizState> emit) async {
    final currentQuestion = state.currentQuestion;
    if (currentQuestion == null ||
        state.isCompleted ||
        state.status.isLoading ||
        state.hintStatus.isLoading) {
      return;
    }

    emit(
      state.copyWith(
        hintStatus: const RequestStatus<String>.loading(),
      ),
    );

    try {
      final hint = await _repository.getHint(question: currentQuestion);
      emit(
        state.copyWith(
          hintStatus: RequestStatus<String>.done(hint),
        ),
      );
    } on AppException catch (e) {
      final message = e.toMessage();
      emit(
        state.copyWith(
          hintStatus: RequestStatus<String>.fail(message),
        ),
      );
    } on Object catch (e, st) {
      final message = UnknownException.spawn(e, st).toMessage();
      emit(
        state.copyWith(
          hintStatus: RequestStatus<String>.fail(message),
        ),
      );
    }
  }
}

