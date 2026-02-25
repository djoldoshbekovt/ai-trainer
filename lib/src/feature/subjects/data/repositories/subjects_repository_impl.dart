import 'dart:async';

import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/utils/service/network/network_status_service.dart';
import 'package:ai_trainer/src/feature/subjects/data/datasources/local/subjects_local_datasource.dart';
import 'package:ai_trainer/src/feature/subjects/data/datasources/remote/subjects_remote_datasource.dart';
import 'package:ai_trainer/src/feature/subjects/domain/repositories/subjects_repository.dart';

class SubjectsRepositoryImpl implements SubjectsRepository {
  SubjectsRepositoryImpl({
    required SubjectsLocalDatasource localDatasource,
    required SubjectsRemoteDatasource remoteDatasource,
    required INetworkStatusService networkStatusService,
  }) : _localDatasource = localDatasource,
       _remoteDatasource = remoteDatasource,
       _networkStatusService = networkStatusService;

  final SubjectsLocalDatasource _localDatasource;
  final SubjectsRemoteDatasource _remoteDatasource;
  final INetworkStatusService _networkStatusService;

  @override
  Future<SubjectsLoadResult> fetchSubjects() async {
    final status = await _networkStatusService.getCurrentStatus();

    if (status == NetworkStatus.offline) {
      final cached = await _localDatasource.loadSubjects();
      if (cached.isNotEmpty) {
        return SubjectsLoadResult(subjects: cached, isFromCache: true);
      }

      throw ConnectionException.spawn();
    }

    try {
      final remote = await _remoteDatasource.fetchSubjects();
      await _localDatasource.saveSubjects(remote);
      return SubjectsLoadResult(subjects: remote, isFromCache: false);
    } on Object catch (error, stackTrace) {
      final cached = await _localDatasource.loadSubjects();
      if (cached.isNotEmpty) {
        return SubjectsLoadResult(subjects: cached, isFromCache: true);
      }
      throw AppExceptionImpl('Нет доступных данных', error: error, st: stackTrace);
    }
  }
}
