import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_helper.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({required this.progress, super.key});
  final ValueListenable<({int progress, String message})>? progress;

  @override
  Widget build(BuildContext context) => Theme(
    data: lightThemeData,
    child: Builder(
      builder: (context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Scaffold(
          body: SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: MediaQuery.sizeOf(context).height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.apps, size: 80),
                const SizedBox(height: 32),
                Text(
                  context.t.core.appTitle,
                  style: context.theme.style((t) => t.title0.w900, (c) => c.black),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
