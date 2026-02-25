import 'package:ai_trainer/src/common/ui/config/radiuses.dart';
import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/ui/config/ui_values.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    super.key,
    required this.option,
    required this.index,
    required this.correctIndex,
    required this.selectedOptionIndex,
    required this.isLastAnswerCorrect,
    required this.onTap,
  });

  final String option;
  final int index;
  final int correctIndex;
  final int? selectedOptionIndex;
  final bool? isLastAnswerCorrect;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themeColors;
    final isSelected = selectedOptionIndex == index;
    final isCorrect = correctIndex == index;
    final hasAnswered = selectedOptionIndex != null;

    Color background = colors.extraWhite;
    Color foreground = colors.black;

    if (hasAnswered) {
      if (isCorrect) {
        background = colors.successSurface;
        foreground = colors.success;
      } else if (isSelected && isLastAnswerCorrect == false) {
        background = colors.errorSurface;
        foreground = colors.error;
      }
    }

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(Radiuses.base.value),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radiuses.base.value),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: UIValues.quizOptionButtonMinHeight),
          padding: const EdgeInsets.symmetric(horizontal: UIValues.horizontalPadding),
          alignment: Alignment.centerLeft,
          child: Text(
            option,
            style: context.theme.style((t) => t.body, (_) => foreground).copyWith(fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}
