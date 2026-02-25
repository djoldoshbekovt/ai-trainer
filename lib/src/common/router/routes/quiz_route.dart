import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/screens/quiz_screen.dart';

part 'quiz_route.g.dart';

@TypedGoRoute<QuizRoute>(path: '/quiz')
class QuizRoute extends GoRouteData with $QuizRoute {
  const QuizRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const QuizScreen();
}

