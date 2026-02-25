import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/src/common/utils/service/navigation/app_navigation_service.dart';
import 'package:ai_trainer/src/common/utils/service/navigation/navigator_key_provider.dart';

final rootNavigatorKey = NavigatorKeyProvider.instance().rootNavigatorKey;

mixin RouterStateMixin<T extends StatefulWidget> on State<T> {
  late final GoRouter router;

  @override
  void initState() {
    final navigatorKeyProvider = NavigatorKeyProvider.instance();
    final navigationService = AppNavigationService(navigatorKeyProvider: navigatorKeyProvider);
    router = navigationService.createRouter();
    super.initState();
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }
}
