import 'package:hive/hive.dart';

import 'package:ai_trainer/src/common/persistence/hive/hive_type_ids.dart';

class QuizProgressHiveModel {
  const QuizProgressHiveModel({
    required this.subjectId,
    required this.currentIndex,
  });

  final String subjectId;
  final int currentIndex;
}

class QuizProgressHiveModelAdapter extends TypeAdapter<QuizProgressHiveModel> {
  @override
  int get typeId => HiveTypeIds.quizProgress;

  @override
  QuizProgressHiveModel read(BinaryReader reader) {
    final subjectId = reader.readString();
    final currentIndex = reader.readInt();
    return QuizProgressHiveModel(subjectId: subjectId, currentIndex: currentIndex);
  }

  @override
  void write(BinaryWriter writer, QuizProgressHiveModel obj) {
    writer
      ..writeString(obj.subjectId)
      ..writeInt(obj.currentIndex);
  }
}

