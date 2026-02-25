import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/ui/config/radiuses.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';

/// Extensions for [ScaffoldMessengerState].
extension ScaffoldMessengerExtension on ScaffoldMessengerState {
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showErrorSnackbar(
    String message, {
    Duration duration = const Duration(seconds: 5),
  }) => showSnackBar(
    _createSnackbar(message, duration: duration, iconColor: (theme) => theme.colors.error, icon: Icons.close),
  );

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showDoneSnackbar(
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) => showSnackBar(
    _createSnackbar(message, duration: duration, iconColor: (theme) => theme.colors.primary, icon: Icons.check),
  );

  SnackBar _createSnackbar(
    String message, {
    required Color Function(ThemeData theme) iconColor,
    required Duration duration,
    required IconData icon,
    bool showCloseIcon = false,
    TextAlign textAlign = TextAlign.start,
  }) {
    final colors = context.themeColors;
    final styles = context.themeStyles;

    return SnackBar(
      content: Row(
        children: [
          Icon(icon, color: iconColor(context.theme)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              message,
              style: styles.xs.copyWith(color: colors.extraWhite),
              textAlign: textAlign,
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      duration: duration,
      showCloseIcon: showCloseIcon,
      padding: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radiuses.base.value)),
      elevation: 0,
      margin: const EdgeInsets.all(16),
      backgroundColor: colors.black,
    );
  }
}
