// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudentAdapter extends TypeAdapter<Student> {
  @override
  final int typeId = 0;

  @override
  Student read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Student(
      id: fields[0] as int,
      name: fields[1] as String,
      age: fields[2] as int,
      lastFollowUp: fields[3] as DateTime?,
      imageUrl: fields[4] as String?,
      localImagePath: fields[5] as String?,
      sessionLogs: (fields[6] as List?)?.cast<SessionLog>(),
      memorizedUntil: fields[7] as String?,
      reviewedUntil: fields[8] as String?,
      notes: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Student obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.lastFollowUp)
      ..writeByte(4)
      ..write(obj.imageUrl)
      ..writeByte(5)
      ..write(obj.localImagePath)
      ..writeByte(6)
      ..write(obj.sessionLogs)
      ..writeByte(7)
      ..write(obj.memorizedUntil)
      ..writeByte(8)
      ..write(obj.reviewedUntil)
      ..writeByte(9)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SessionLogAdapter extends TypeAdapter<SessionLog> {
  @override
  final int typeId = 1;

  @override
  SessionLog read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SessionLog(
      date: fields[0] as DateTime,
      content: fields[1] as String?,
      evaluation: fields[2] as String?,
      commonMistakes: fields[3] as String?,
      nextHomework: fields[4] as String?,
      note: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SessionLog obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.content)
      ..writeByte(2)
      ..write(obj.evaluation)
      ..writeByte(3)
      ..write(obj.commonMistakes)
      ..writeByte(4)
      ..write(obj.nextHomework)
      ..writeByte(5)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionLogAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
