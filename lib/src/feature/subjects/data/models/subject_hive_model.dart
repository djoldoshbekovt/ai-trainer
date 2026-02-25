import 'package:hive/hive.dart';

import 'package:ai_trainer/src/common/persistence/hive/hive_type_ids.dart';

class SubjectHiveModel {
  const SubjectHiveModel({required this.id, required this.title, required this.icon});

  final String id;
  final String title;
  final String icon;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubjectHiveModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          icon == other.icon;

  @override
  int get hashCode => Object.hash(id, title, icon);
}

class SubjectHiveModelAdapter extends TypeAdapter<SubjectHiveModel> {
  @override
  int get typeId => HiveTypeIds.subject;

  @override
  SubjectHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{for (var i = 0; i < numOfFields; i++) reader.readByte(): reader.read()};
    return SubjectHiveModel(id: fields[0] as String, title: fields[1] as String, icon: fields[2] as String);
  }

  @override
  void write(BinaryWriter writer, SubjectHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.icon);
  }
}
