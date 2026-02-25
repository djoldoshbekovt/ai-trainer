// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$quizRoute];

RouteBase get $quizRoute =>
    GoRouteData.$route(path: '/quiz', factory: $QuizRoute._fromState);

mixin $QuizRoute on GoRouteData {
  static QuizRoute _fromState(GoRouterState state) => const QuizRoute();

  @override
  String get location => GoRouteData.$location('/quiz');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
