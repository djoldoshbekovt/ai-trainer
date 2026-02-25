import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class AppBuilder extends StatelessWidget {
  const AppBuilder({required this.router, required this.child, super.key});

  final GoRouter router;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
