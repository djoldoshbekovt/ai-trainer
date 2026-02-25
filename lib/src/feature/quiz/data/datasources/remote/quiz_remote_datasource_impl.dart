part of 'quiz_remote_datasource.dart';

class QuizRemoteDatasourceImpl implements QuizRemoteDatasource {
  const QuizRemoteDatasourceImpl();

  static const _mockQuestionsBySubject = <String, List<Question>>{
    'm1': [
      Question(
        id: 101,
        text: 'Чему равна гравитационная постоянная?',
        options: ['6.67', '9.81', '3.14', '1.61'],
        correctIndex: 0,
      ),
      Question(
        id: 102,
        text: 'Сколько будет 2 + 2 * 2?',
        options: ['4', '6', '8', '2'],
        correctIndex: 1,
      ),
      Question(
        id: 103,
        text: 'Производная x² равна...',
        options: ['x', '2x', 'x³', '2'],
        correctIndex: 1,
      ),
      Question(
        id: 104,
        text: 'Решите уравнение: 3x - 6 = 0',
        options: ['x = 2', 'x = -2', 'x = 3', 'x = 6'],
        correctIndex: 0,
      ),
      Question(
        id: 105,
        text: 'Чему равна сумма внутренних углов треугольника?',
        options: ['90°', '180°', '270°', '360°'],
        correctIndex: 1,
      ),
    ],
    'p2': [
      Question(
        id: 201,
        text: 'Как обозначается ускорение свободного падения?',
        options: ['G', 'g', 'F', 'a'],
        correctIndex: 1,
      ),
      Question(
        id: 202,
        text: 'Единица измерения силы в СИ:',
        options: ['Джоуль', 'Ньютон', 'Ватт', 'Паскаль'],
        correctIndex: 1,
      ),
      Question(
        id: 203,
        text: 'Формула второго закона Ньютона:',
        options: ['F = ma', 'E = mc²', 'p = mv', 'U = IR'],
        correctIndex: 0,
      ),
      Question(
        id: 204,
        text: 'Скорость света приблизительно равна...',
        options: ['3·10³ м/с', '3·10⁶ м/с', '3·10⁸ м/с', '3·10¹² м/с'],
        correctIndex: 2,
      ),
    ],
    'h3': [
      Question(
        id: 301,
        text: 'В каком году началась Вторая мировая война?',
        options: ['1914', '1939', '1945', '1812'],
        correctIndex: 1,
      ),
      Question(
        id: 302,
        text: 'Кто был первым президентом США?',
        options: ['Авраам Линкольн', 'Джордж Вашингтон', 'Томас Джефферсон', 'Франклин Рузвельт'],
        correctIndex: 1,
      ),
      Question(
        id: 303,
        text: 'Какое событие принято считать окончанием Средневековья?',
        options: ['Падение Константинополя', 'Открытие Америки', 'Реформация', 'Французская революция'],
        correctIndex: 0,
      ),
      Question(
        id: 304,
        text: 'В каком веке произошла Французская революция?',
        options: ['XVII', 'XVIII', 'XIX', 'XVI'],
        correctIndex: 1,
      ),
    ],
  };

  @override
  Future<List<Question>> fetchQuestions({required String subjectId}) async {
    await Future<void>.delayed(DurationConstants.mockNetworkDelayQuiz);
    return _mockQuestionsBySubject[subjectId] ?? const <Question>[];
  }
}

