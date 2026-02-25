abstract class DurationConstants {
  /// Таймаут проверки соединения (например, в [NetworkStatusService.getCurrentStatus]).
  static const Duration networkCheckTimeout = Duration(seconds: 3);

  /// Таймауты HTTP (для будущего API-клиента).
  static const Duration connectionTimeout = Duration(minutes: 1);
  static const Duration receiveTimeout = Duration(minutes: 1);

  /// Задержка имитации сети при загрузке списка предметов (mock).
  static const Duration mockNetworkDelaySubjects = Duration(milliseconds: 900);

  /// Задержка имитации сети при загрузке вопросов квиза (mock).
  static const Duration mockNetworkDelayQuiz = Duration(milliseconds: 600);

  /// Пауза после выбора ответа перед переходом к следующему вопросу.
  static const Duration answerTransitionDelay = Duration(milliseconds: 700);
}
