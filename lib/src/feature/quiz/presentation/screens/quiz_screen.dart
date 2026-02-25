import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/models/dependencies.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:ai_trainer/src/common/ui/widget/error_content.dart';
import 'package:ai_trainer/src/common/utils/extension/scaffold_messenger_extension.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/remote/quiz_remote_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/repositories/quiz_repository_impl.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/bloc/quiz_bloc.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/widgets/quiz_completed_content.dart';
import 'package:ai_trainer/src/feature/quiz/presentation/widgets/quiz_question_content.dart';
import 'package:ai_trainer/src/feature/subjects/domain/subject.dart';

/// Экран тренажера (квиз).
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dependencies = Dependencies.of(context);
    final routerState = GoRouterState.of(context);
    final subject = routerState.extra is Subject ? routerState.extra as Subject : null;
    if (subject == null) {
      return Scaffold(body: Center(child: Text(context.t.quiz.noQuestions)));
    }

    return BlocProvider(
      create: (_) {
        final repository = QuizRepositoryImpl(
          localDatasource: dependencies.quizLocalDatasource,
          questionsLocalDatasource: dependencies.quizQuestionsLocalDatasource,
          remoteDatasource: const QuizRemoteDatasourceImpl(),
          networkStatusService: dependencies.networkStatusService,
        );
        return QuizBloc(repository: repository, subjectId: subject.id)..add(const QuizLoadRequested());
      },
      child: const _QuizView(),
    );
  }
}

class _QuizView extends StatelessWidget {
  const _QuizView();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        context.t.quiz.screenTitle,
        style: context.theme.style((t) => t.title2.copyWith(fontWeight: FontWeight.w500), (c) => c.black),
      ),
    ),
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocConsumer<QuizBloc, QuizState>(
          listenWhen: (previous, current) =>
              previous.hintStatus != current.hintStatus && (current.hintStatus.isFailure || current.hintStatus.isDone),
          listener: (context, state) {
            final hintStatus = state.hintStatus;
            final message = hintStatus.message?.text;

            if (hintStatus.isFailure && message != null && message.isNotEmpty) {
              ScaffoldMessenger.of(context).showErrorSnackbar(message);
              return;
            }

            final hintText = hintStatus.data;
            if (hintStatus.isDone && hintText != null && hintText.isNotEmpty) {
              showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(context.t.quiz.hintButton),
                  content: Text(hintText),
                  actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK'))],
                ),
              );
            }
          },
          builder: (context, state) {
            final status = state.status;

            if (status.isLoading && state.currentQuestion == null && !state.isCompleted) {
              return const Center(child: CircularProgressIndicator());
            }

            if (status.isFailure) {
              final message = status.message?.text ?? context.t.quiz.loadError;
              return ErrorContent(
                message: message,
                onRetry: () => context.read<QuizBloc>().add(const QuizLoadRequested()),
              );
            }

            if (state.isCompleted) {
              return QuizCompletedContent(state: state);
            }

            final question = state.currentQuestion;
            if (question == null) {
              return Center(child: Text(context.t.quiz.noQuestions));
            }

            return QuizQuestionContent(state: state, question: question);
          },
        ),
      ),
    ),
  );
}
