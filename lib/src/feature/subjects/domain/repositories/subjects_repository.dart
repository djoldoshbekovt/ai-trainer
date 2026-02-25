import 'package:ai_trainer/src/feature/subjects/domain/subject.dart';

class SubjectsLoadResult {
  const SubjectsLoadResult({
    required this.subjects,
    required this.isFromCache,
  });

  final List<Subject> subjects;
  final bool isFromCache;
}

abstract interface class SubjectsRepository {
  Future<SubjectsLoadResult> fetchSubjects();
}

