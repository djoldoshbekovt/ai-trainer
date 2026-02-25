part of 'quiz_bloc.dart';

@freezed
sealed class QuizEvent with _$QuizEvent {
  const factory QuizEvent.loadRequested() = QuizLoadRequested;

  const factory QuizEvent.answerSelected(int optionIndex) = QuizAnswerSelected;

  const factory QuizEvent.hintRequested() = QuizHintRequested;
}

