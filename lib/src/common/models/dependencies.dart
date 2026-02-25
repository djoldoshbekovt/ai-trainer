import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/utils/service/network/network_status_service.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_local_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_questions_local_datasource.dart';
import 'package:ai_trainer/src/feature/subjects/data/datasources/local/subjects_local_datasource.dart';

/// Dependencies
class Dependencies {
  Dependencies();

  factory Dependencies.of(BuildContext context) => InheritedDependencies.of(context);
  Widget inject({required Widget child, Key? key}) => InheritedDependencies(dependencies: this, key: key, child: child);

  late final SubjectsLocalDatasource subjectsLocalDatasource;
  late final QuizLocalDatasource quizLocalDatasource;
  late final QuizQuestionsLocalDatasource quizQuestionsLocalDatasource;
  late final INetworkStatusService networkStatusService;
}

/// {@template inherited_dependencies}
/// InheritedDependencies widget.
/// {@endtemplate}
class InheritedDependencies extends InheritedWidget {
  const InheritedDependencies({required this.dependencies, required super.child, super.key});

  final Dependencies dependencies;

  static Dependencies? maybeOf(BuildContext context) =>
      (context.getElementForInheritedWidgetOfExactType<InheritedDependencies>()?.widget as InheritedDependencies?)
          ?.dependencies;

  static Never _notFound() => throw ArgumentError('Out of scope, not found InheritedDependencies', 'out_of_scope');

  static Dependencies of(BuildContext context) => maybeOf(context) ?? _notFound();

  @override
  bool updateShouldNotify(covariant InheritedDependencies oldWidget) => false;
}
