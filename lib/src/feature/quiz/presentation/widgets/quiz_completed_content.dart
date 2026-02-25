import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/bloc/quiz_bloc.dart';

class QuizCompletedContent extends StatelessWidget {
  const QuizCompletedContent({super.key, required this.state});

  final QuizState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(Icons.emoji_events_outlined, size: 64, color: context.themeColors.primary),
        const SizedBox(height: 16),
        Text(
          context.t.quiz.congratsTitle,
          style: context.theme.style((t) => t.title1, (c) => c.black),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          context.t.quiz.congratsBody(correct: state.correctCount, total: state.questions.length),
          style: context.theme.style((t) => t.body, (c) => c.grey),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        ElevatedButton(onPressed: () => context.pop(), child: Text(context.t.quiz.backToSubjects)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => context.read<QuizBloc>().add(const QuizLoadRequested()),
          child: Text(context.t.quiz.retry),
        ),
      ],
    );
  }
}
