import 'package:flutter/material.dart';

/// Provider of navigation keys (singleton).
class NavigatorKeyProvider {
  factory NavigatorKeyProvider.instance() {
    _instance ??= NavigatorKeyProvider._();
    return _instance!;
  }

  NavigatorKeyProvider._();

  static NavigatorKeyProvider? _instance;

  final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  /// Optional shell navigator key (for future bottom navigation / shells).
  final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');
}
