import 'dart:async';

import 'package:ai_trainer/src/common/constant/duration_constants.dart';
import 'package:ai_trainer/src/feature/quiz/domain/question.dart';

part 'quiz_remote_datasource_impl.dart';

abstract interface class QuizRemoteDatasource {
  Future<List<Question>> fetchQuestions({required String subjectId});
}

