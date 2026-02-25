// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subjects_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$subjectModelsRoute];

RouteBase get $subjectModelsRoute =>
    GoRouteData.$route(path: '/', factory: $SubjectModelsRoute._fromState);

mixin $SubjectModelsRoute on GoRouteData {
  static SubjectModelsRoute _fromState(GoRouterState state) =>
      const SubjectModelsRoute();

  @override
  String get location => GoRouteData.$location('/');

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
