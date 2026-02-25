import 'package:hive/hive.dart';

import 'package:ai_trainer/src/feature/quiz/data/models/quiz_progress_hive_model.dart';

part 'quiz_local_datasource_impl.dart';

abstract interface class QuizLocalDatasource {
  Future<int?> loadCurrentIndex(String subjectId);

  Future<void> saveCurrentIndex(String subjectId, int currentIndex);

  Future<void> clearProgress(String subjectId);
}

