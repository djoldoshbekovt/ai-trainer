import 'dart:async';
import 'dart:math';

import 'package:ai_trainer/src/common/models/exceptions/src/api_exception.dart';
import 'package:ai_trainer/src/common/models/exceptions/src/app_exception.dart';
import 'package:ai_trainer/src/common/utils/service/network/network_status_service.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_local_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/local/quiz_questions_local_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/data/datasources/remote/quiz_remote_datasource.dart';
import 'package:ai_trainer/src/feature/quiz/domain/repositories/quiz_repository.dart';
import 'package:ai_trainer/src/feature/quiz/domain/question.dart';

class QuizRepositoryImpl implements QuizRepository {
  QuizRepositoryImpl({
    required QuizLocalDatasource localDatasource,
    required QuizQuestionsLocalDatasource questionsLocalDatasource,
    required QuizRemoteDatasource remoteDatasource,
    required INetworkStatusService networkStatusService,
  }) : _localDatasource = localDatasource,
       _questionsLocalDatasource = questionsLocalDatasource,
       _remoteDatasource = remoteDatasource,
       _networkStatusService = networkStatusService;

  final QuizLocalDatasource _localDatasource;
  final QuizQuestionsLocalDatasource _questionsLocalDatasource;
  final QuizRemoteDatasource _remoteDatasource;
  final INetworkStatusService _networkStatusService;
  static final Random _random = Random();

  @override
  Future<QuizLoadResult> loadQuiz({required String subjectId}) async {
    Future<int> loadIndex() async => (await _localDatasource.loadCurrentIndex(subjectId)) ?? 0;

    final status = await _networkStatusService.getCurrentStatus();

    if (status == NetworkStatus.offline) {
      final cachedQuestions = await _questionsLocalDatasource.loadQuestions(subjectId);
      final savedIndex = await loadIndex();
      if (cachedQuestions.isNotEmpty) {
        final clampedIndex = _clampIndex(savedIndex, cachedQuestions.length);
        return QuizLoadResult(questions: cachedQuestions, currentIndex: clampedIndex, isFromCache: true);
      }
      throw ConnectionException.spawn();
    }

    try {
      final questions = await _remoteDatasource.fetchQuestions(subjectId: subjectId);
      await _questionsLocalDatasource.saveQuestions(subjectId, questions);
      final savedIndex = await loadIndex();
      final clampedIndex = _clampIndex(savedIndex, questions.length);
      return QuizLoadResult(questions: questions, currentIndex: clampedIndex, isFromCache: false);
    } on Object catch (error, stackTrace) {
      final cachedQuestions = await _questionsLocalDatasource.loadQuestions(subjectId);
      final savedIndex = await loadIndex();
      if (cachedQuestions.isNotEmpty) {
        final clampedIndex = _clampIndex(savedIndex, cachedQuestions.length);
        return QuizLoadResult(questions: cachedQuestions, currentIndex: clampedIndex, isFromCache: true);
      }
      throw AppExceptionImpl('Нет доступных вопросов', error: error, st: stackTrace);
    }
  }

  @override
  Future<void> saveProgress({required String subjectId, required int currentIndex}) =>
      _localDatasource.saveCurrentIndex(subjectId, currentIndex);

  @override
  Future<void> clearProgress({required String subjectId}) => _localDatasource.clearProgress(subjectId);

  @override
  Future<String> getHint({required Question question}) async {
    await Future<void>.delayed(const Duration(seconds: 1));

    final shouldFail = _random.nextDouble() < 0.2;
    if (shouldFail) {
      throw TimeoutException.spawn();
    }

    return 'Подумай над формулировкой: "${question.text}". Попробуйте сначала исключить явно неверные варианты.';
  }

  int _clampIndex(int index, int length) {
    if (length == 0) return 0;
    if (index < 0) return 0;
    if (index >= length) return length - 1;
    return index;
  }
}
