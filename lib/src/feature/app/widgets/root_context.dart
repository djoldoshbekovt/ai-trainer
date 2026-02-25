import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/models/dependencies.dart';
import 'package:ai_trainer/src/feature/app/app.dart';

class RootContext extends StatelessWidget {
  const RootContext({required this.dependencies, super.key});
  final Dependencies dependencies;

  @override
  Widget build(BuildContext context) => dependencies.inject(child: const App());
}
