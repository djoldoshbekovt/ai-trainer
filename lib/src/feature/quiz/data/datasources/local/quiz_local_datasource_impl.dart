part of 'quiz_local_datasource.dart';

class QuizLocalDatasourceImpl implements QuizLocalDatasource {
  QuizLocalDatasourceImpl({required Box<QuizProgressHiveModel> box}) : _box = box;

  final Box<QuizProgressHiveModel> _box;

  @override
  Future<int?> loadCurrentIndex(String subjectId) async {
    final progress = _box.get(subjectId);
    return progress?.currentIndex;
  }

  @override
  Future<void> saveCurrentIndex(String subjectId, int currentIndex) async {
    final progress = QuizProgressHiveModel(subjectId: subjectId, currentIndex: currentIndex);
    await _box.put(subjectId, progress);
  }

  @override
  Future<void> clearProgress(String subjectId) async {
    await _box.delete(subjectId);
  }
}

