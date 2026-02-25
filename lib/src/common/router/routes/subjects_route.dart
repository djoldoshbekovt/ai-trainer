import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/src/feature/subjects/presentation/screens/subjects_screen.dart';

part 'subjects_route.g.dart';

@TypedGoRoute<SubjectModelsRoute>(path: '/')
class SubjectModelsRoute extends GoRouteData with $SubjectModelsRoute {
  const SubjectModelsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SubjectsScreen();
}
