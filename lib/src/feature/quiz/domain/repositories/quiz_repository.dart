import 'package:ai_trainer/src/feature/quiz/domain/question.dart';

class QuizLoadResult {
  const QuizLoadResult({
    required this.questions,
    required this.currentIndex,
    required this.isFromCache,
  });

  final List<Question> questions;
  final int currentIndex;
  final bool isFromCache;
}

abstract interface class QuizRepository {
  Future<QuizLoadResult> loadQuiz({required String subjectId});

  Future<void> saveProgress({required String subjectId, required int currentIndex});

  Future<void> clearProgress({required String subjectId});

  Future<String> getHint({required Question question});
}


