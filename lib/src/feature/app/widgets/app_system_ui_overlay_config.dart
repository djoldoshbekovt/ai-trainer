import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ai_trainer/src/common/constant/system_overlay_styles.dart';
import 'package:ai_trainer/src/feature/initialization/data/platform/platform_initialization.dart';

class AppSystemUiOverlayConfig extends StatefulWidget {
  const AppSystemUiOverlayConfig({required this.child, super.key});

  final Widget child;

  @override
  State<AppSystemUiOverlayConfig> createState() => _AppSystemUiOverlayConfigState();
}

class _AppSystemUiOverlayConfigState extends State<AppSystemUiOverlayConfig> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      $platformInitializationCompleted();
    });
  }

  @override
  Widget build(BuildContext context) =>
      AnnotatedRegion<SystemUiOverlayStyle>(value: systemUiOverlayStyleWhenLight, child: widget.child);
}
