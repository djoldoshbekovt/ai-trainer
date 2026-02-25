import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/src/common/router/routes/quiz_route.dart';
import 'package:ai_trainer/src/common/router/routes/subjects_route.dart';
import 'package:ai_trainer/src/common/utils/service/navigation/navigator_key_provider.dart';

/// Application navigation service (creates configured GoRouter).
class AppNavigationService {
  AppNavigationService({required NavigatorKeyProvider navigatorKeyProvider})
    : _navigatorKeyProvider = navigatorKeyProvider;

  final NavigatorKeyProvider _navigatorKeyProvider;

  GoRouter createRouter({Listenable? refreshListenable}) => GoRouter(
    navigatorKey: _navigatorKeyProvider.rootNavigatorKey,
    routes: [$subjectModelsRoute, $quizRoute],
    refreshListenable: refreshListenable,
    initialLocation: const SubjectModelsRoute().location,
    debugLogDiagnostics: true,
  );
}
