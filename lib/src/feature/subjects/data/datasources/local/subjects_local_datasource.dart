import 'package:hive/hive.dart';

import 'package:ai_trainer/src/common/utils/service/cache/entity_cache_service.dart';
import 'package:ai_trainer/src/feature/subjects/data/models/subject_hive_model.dart';
import 'package:ai_trainer/src/feature/subjects/domain/subject.dart';

part 'subjects_local_datasource_impl.dart';

abstract interface class SubjectsLocalDatasource {
  Future<void> saveSubjects(List<Subject> subjects);

  Future<List<Subject>> loadSubjects();
}

