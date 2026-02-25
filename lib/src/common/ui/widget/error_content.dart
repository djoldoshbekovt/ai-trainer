import 'package:flutter/material.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';

/// Единообразный вывод ошибки: центр, текст стилем body + error, опционально кнопка повтора.
/// [message] — локализованная строка (например, context.t.subjects.loadError или status.message?.text).
class ErrorContent extends StatelessWidget {
  const ErrorContent({
    required this.message,
    this.padding = const EdgeInsets.all(24),
    this.onRetry,
    super.key,
  });

  final String message;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              style: context.theme.style((t) => t.body, (c) => c.error),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(onPressed: onRetry, child: Text(context.t.core.retry)),
            ],
          ],
        ),
      ),
    );
  }
}
