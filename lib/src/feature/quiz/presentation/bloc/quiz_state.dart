part of 'quiz_bloc.dart';

@freezed
abstract class QuizState with _$QuizState {
  const factory QuizState({
    @Default(RequestStatus<List<Question>>.idle())
    RequestStatus<List<Question>> status,
    @Default(<Question>[]) List<Question> questions,
    @Default(0) int currentIndex,
    int? selectedOptionIndex,
    bool? isLastAnswerCorrect,
    @Default(false) bool isCompleted,
    @Default(false) bool isFromCache,
    @Default(0) int correctCount,
    @Default(RequestStatus<String>.idle())
    RequestStatus<String> hintStatus,
  }) = _QuizState;

  const QuizState._();

  Question? get currentQuestion =>
      questions.isEmpty || currentIndex < 0 || currentIndex >= questions.length ? null : questions[currentIndex];
}

