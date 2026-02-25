import 'package:hive/hive.dart';

import 'package:ai_trainer/src/feature/quiz/data/models/quiz_question_hive_model.dart';
import 'package:ai_trainer/src/feature/quiz/domain/question.dart';

part 'quiz_questions_local_datasource_impl.dart';

abstract interface class QuizQuestionsLocalDatasource {
  Future<void> saveQuestions(String subjectId, List<Question> questions);

  Future<List<Question>> loadQuestions(String subjectId);
}

