import 'dart:async';

import 'package:ai_trainer/src/common/constant/duration_constants.dart';
import 'package:ai_trainer/src/feature/subjects/domain/subject.dart';

part 'subjects_remote_datasource_impl.dart';

abstract interface class SubjectsRemoteDatasource {
  Future<List<Subject>> fetchSubjects();
}
