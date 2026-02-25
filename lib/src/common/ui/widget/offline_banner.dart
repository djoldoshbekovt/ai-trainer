import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';

/// Единообразный баннер «офлайн»: иконка + текст.
/// [message] — локализованная строка (например, context.t.subjects.offlineBanner).
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({required this.message, this.padding, super.key});

  final String message;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final effectivePadding = padding ?? const EdgeInsets.fromLTRB(16, 12, 16, 4);
    return Padding(
      padding: effectivePadding,
      child: Row(
        children: [
          Icon(Icons.wifi_off, size: 16, color: context.themeColors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: context.theme.style((t) => t.xs, (c) => c.grey),
            ),
          ),
        ],
      ),
    );
  }
}
