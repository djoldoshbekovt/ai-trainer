import 'package:flutter/material.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/router/router.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_helper.dart';
import 'package:ai_trainer/src/feature/app/widgets/app_builder.dart';
import 'package:ai_trainer/src/feature/app/widgets/app_system_ui_overlay_config.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with RouterStateMixin<App> {
  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);

    return AppSystemUiOverlayConfig(
      child: MaterialApp.router(
        title: t.core.appTitle,
        theme: lightThemeData,
        routerConfig: router,
        builder: (context, child) => AppBuilder(router: router, child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
