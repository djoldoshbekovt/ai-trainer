import 'package:ai_trainer/src/common/ui/config/ui_values.dart';
import 'package:ai_trainer/src/feature/subjects/presentation/widgets/subject_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/models/dependencies.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:ai_trainer/src/common/ui/widget/error_content.dart';
import 'package:ai_trainer/src/common/ui/widget/offline_banner.dart';
import 'package:ai_trainer/src/feature/subjects/data/datasources/remote/subjects_remote_datasource.dart';
import 'package:ai_trainer/src/feature/subjects/data/repositories/subjects_repository_impl.dart';
import 'package:ai_trainer/src/feature/subjects/presentation/bloc/subjects_bloc.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dependencies = Dependencies.of(context);
    return BlocProvider(
      create: (_) {
        final repository = SubjectsRepositoryImpl(
          localDatasource: dependencies.subjectsLocalDatasource,
          remoteDatasource: SubjectsRemoteDatasourceImpl(),
          networkStatusService: dependencies.networkStatusService,
        );
        return SubjectsBloc(repository)..add(const SubjectsEvent.loadRequested());
      },
      child: const _SubjectsView(),
    );
  }
}

class _SubjectsView extends StatelessWidget {
  const _SubjectsView();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        context.t.subjects.screenTitle,
        style: context.theme.style((t) => t.title2.copyWith(fontWeight: FontWeight.w500), (c) => c.black),
      ),
    ),
    body: SafeArea(
      child: BlocBuilder<SubjectsBloc, SubjectsState>(
        builder: (context, state) {
          final status = state.status;
          final subjects = state.subjects;
          return Column(
            children: [
              if (state.isFromCache) OfflineBanner(message: context.t.subjects.offlineBanner),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<SubjectsBloc>().add(const SubjectsEvent.loadRequested());
                  },
                  child: Builder(
                    builder: (context) {
                      if (status.isLoading && subjects.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (status.isFailure && subjects.isEmpty) {
                        final message = status.message?.text ?? context.t.subjects.loadError;
                        return ListView(children: [ErrorContent(message: message)]);
                      }
                      return ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: UIValues.horizontalPadding,
                          vertical: UIValues.verticalPadding,
                        ),
                        itemCount: subjects.length,
                        separatorBuilder: (_, _) => SizedBox(height: UIValues.separationPadding),
                        itemBuilder: (context, index) {
                          final subject = subjects[index];
                          return SubjectCard(
                            title: subject.title,
                            onTap: () => context.push('/quiz', extra: subject),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}
