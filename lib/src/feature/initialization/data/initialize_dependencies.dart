import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart' as hive_core;
import 'package:l/l.dart';
import 'package:ai_trainer/src/common/bloc/bloc_ioc.dart';
import 'package:ai_trainer/src/common/models/dependencies.dart';
import 'package:ai_trainer/src/common/persistence/hive/hive_type_ids.dart';
import 'package:ai_trainer/src/common/utils/service/network/network_status_service.dart';
import 'package:ai_trainer/src/feature/initialization/data/platform/platform_initialization.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_local_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_questions_local_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/models/quiz_progress_hive_model.dart';
import 'package:ai_trainer/src/feature/quiz/data/models/quiz_question_hive_model.dart';
import 'package:ai_trainer/src/feature/subjects/data/datasources/local/subjects_local_datasource.dart';
import 'package:ai_trainer/src/feature/subjects/data/models/subject_hive_model.dart';

/// Initializes the app and returns a [Dependencies] object.
Future<Dependencies> $initializeDependencies({void Function(int progress, String message)? onProgress}) async {
  final dependencies = Dependencies();
  final totalSteps = _initializationSteps.length;
  var currentStep = 0;

  for (final step in _initializationSteps.entries) {
    try {
      currentStep++;
      final percent = (currentStep * 100 ~/ totalSteps).clamp(0, 100);
      onProgress?.call(percent, step.key);
      l.v6('Initialization | $currentStep/$totalSteps ($percent%) | "${step.key}"');
      await step.value(dependencies);
    } on Object catch (error, stackTrace) {
      l.e('Initialization failed at step "${step.key}": $error', stackTrace);
      Error.throwWithStackTrace('Initialization failed at step "${step.key}": $error', stackTrace);
    }
  }

  return dependencies;
}

typedef _InitializationStep = Future<void> Function(Dependencies dependencies);

final Map<String, _InitializationStep> _initializationSteps = <String, _InitializationStep>{
  'Platform pre-initialization': (_) => $platformInitialization(),
  'Configure Bloc': (_) async {
    $configureBloc();
  },
  'Hive': (_) async {
    await Hive.initFlutter();
  },
  'Subjects local datasource': (dependencies) async {
    if (!hive_core.Hive.isAdapterRegistered(HiveTypeIds.subject)) {
      hive_core.Hive.registerAdapter(SubjectHiveModelAdapter());
    }
    final box = await hive_core.Hive.openBox<SubjectHiveModel>('subjects_box');
    dependencies.subjectsLocalDatasource = SubjectsLocalDatasourceImpl(box: box);
  },
  'Quiz local datasource': (dependencies) async {
    if (!hive_core.Hive.isAdapterRegistered(HiveTypeIds.quizProgress)) {
      hive_core.Hive.registerAdapter(QuizProgressHiveModelAdapter());
    }
    final box = await hive_core.Hive.openBox<QuizProgressHiveModel>('quiz_progress_box');
    dependencies.quizLocalDatasource = QuizLocalDatasourceImpl(box: box);
  },
  'Quiz questions local datasource': (dependencies) async {
    if (!hive_core.Hive.isAdapterRegistered(HiveTypeIds.quizQuestion)) {
      hive_core.Hive.registerAdapter(QuizQuestionHiveModelAdapter());
    }
    final box = await hive_core.Hive.openBox<QuizQuestionHiveModel>('quiz_questions_box');
    dependencies.quizQuestionsLocalDatasource = QuizQuestionsLocalDatasourceImpl(box: box);
  },
  'NetworkStatusService': (dependencies) async {
    dependencies.networkStatusService = NetworkStatusService();
  },
  'Splash screen': (_) async {
    await Future<void>.delayed(const Duration(seconds: 2));
  },
};
