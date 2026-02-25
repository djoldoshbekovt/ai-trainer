import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:ai_trainer/src/common/ui/widget/offline_banner.dart';
import 'package:ai_trainer/src/feature/quiz/domain/question.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/bloc/quiz_bloc.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/widgets/quiz_option_tile.dart';

class QuizQuestionContent extends StatelessWidget {
  const QuizQuestionContent({super.key, required this.state, required this.question});

  final QuizState state;
  final Question question;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isFromCache)
          OfflineBanner(message: context.t.quiz.offlineBanner, padding: const EdgeInsets.only(bottom: 8)),
        Text(
          context.t.quiz.questionCounter(index: state.currentIndex + 1, total: state.questions.length),
          style: context.theme.style((t) => t.xs, (c) => c.grey),
        ),
        const SizedBox(height: 8),
        Text(question.text, style: context.theme.style((t) => t.title2, (c) => c.black)),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            itemCount: question.options.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) => QuizOptionTile(
              option: question.options[index],
              index: index,
              correctIndex: question.correctIndex,
              selectedOptionIndex: state.selectedOptionIndex,
              isLastAnswerCorrect: state.isLastAnswerCorrect,
              onTap: state.selectedOptionIndex == null
                  ? () => context.read<QuizBloc>().add(QuizAnswerSelected(index))
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: ElevatedButton.icon(
            onPressed: state.hintStatus.isLoading
                ? null
                : () => context.read<QuizBloc>().add(const QuizHintRequested()),
            icon: state.hintStatus.isLoading
                ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(Icons.lightbulb_outline, color: context.themeColors.extraWhite),
            label: Text(
              context.t.quiz.hintButton,
              style: context.theme.style((t) => t.body.copyWith(fontWeight: FontWeight.w600), (c) => c.extraWhite),
            ),
          ),
        ),
      ],
    );
  }
}
