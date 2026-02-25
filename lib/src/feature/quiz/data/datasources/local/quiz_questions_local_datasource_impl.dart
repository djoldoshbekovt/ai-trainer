part of 'quiz_questions_local_datasource.dart';

class QuizQuestionsLocalDatasourceImpl implements QuizQuestionsLocalDatasource {
  QuizQuestionsLocalDatasourceImpl({required Box<QuizQuestionHiveModel> box}) : _box = box;

  final Box<QuizQuestionHiveModel> _box;

  @override
  Future<void> saveQuestions(String subjectId, List<Question> questions) async {
    final keysToDelete = <dynamic>[];
    for (final key in _box.keys) {
      final value = _box.get(key);
      if (value?.subjectId == subjectId) {
        keysToDelete.add(key);
      }
    }
    if (keysToDelete.isNotEmpty) {
      await _box.deleteAll(keysToDelete);
    }

    final entries = <dynamic, QuizQuestionHiveModel>{
      for (final question in questions)
        '${subjectId}_${question.id}': QuizQuestionHiveModel(
          subjectId: subjectId,
          id: question.id,
          text: question.text,
          options: question.options,
          correctIndex: question.correctIndex,
        ),
    };
    await _box.putAll(entries);
  }

  @override
  Future<List<Question>> loadQuestions(String subjectId) async {
    final models = _box.values.where((m) => m.subjectId == subjectId).toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    return models
        .map(
          (m) => Question(
            id: m.id,
            text: m.text,
            options: List<String>.from(m.options),
            correctIndex: m.correctIndex,
          ),
        )
        .toList(growable: false);
  }
}

