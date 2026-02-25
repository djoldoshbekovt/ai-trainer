import 'package:hive/hive.dart';

import 'package:ai_trainer/src/common/persistence/hive/hive_type_ids.dart';

class QuizQuestionHiveModel {
  const QuizQuestionHiveModel({
    required this.subjectId,
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
  });

  final String subjectId;
  final int id;
  final String text;
  final List<String> options;
  final int correctIndex;
}

class QuizQuestionHiveModelAdapter extends TypeAdapter<QuizQuestionHiveModel> {
  @override
  int get typeId => HiveTypeIds.quizQuestion;

  @override
  QuizQuestionHiveModel read(BinaryReader reader) {
    final subjectId = reader.readString();
    final id = reader.readInt();
    final optionsLength = reader.readInt();
    final options = <String>[];
    for (var i = 0; i < optionsLength; i++) {
      options.add(reader.readString());
    }
    final text = reader.readString();
    final correctIndex = reader.readInt();
    return QuizQuestionHiveModel(
      subjectId: subjectId,
      id: id,
      text: text,
      options: options,
      correctIndex: correctIndex,
    );
  }

  @override
  void write(BinaryWriter writer, QuizQuestionHiveModel obj) {
    writer
      ..writeString(obj.subjectId)
      ..writeInt(obj.id)
      ..writeInt(obj.options.length);
    for (final option in obj.options) {
      writer.writeString(option);
    }
    writer
      ..writeString(obj.text)
      ..writeInt(obj.correctIndex);
  }
}

