import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 0)
class Student extends HiveObject {
  @HiveField(0)
  int id;
  @HiveField(1)
  String name;
  @HiveField(2)
  int age;
  @HiveField(3)
  DateTime? lastFollowUp;
  @HiveField(4)
  String? imageUrl;
  @HiveField(5)
  String? localImagePath;
  @HiveField(6)
  List<SessionLog> sessionLogs;
  @HiveField(7)
  String? memorizedUntil;
  @HiveField(8)
  String? reviewedUntil;
  @HiveField(9)
  String? notes;

  Student({
    required this.id,
    required this.name,
    required this.age,
    this.lastFollowUp,
    this.imageUrl,
    this.localImagePath,
    List<SessionLog>? sessionLogs,
    this.memorizedUntil,
    this.reviewedUntil,
    this.notes,
  }) : sessionLogs = sessionLogs ?? [];
}

@HiveType(typeId: 1)
class SessionLog extends HiveObject {
  @HiveField(0)
  DateTime date;
  @HiveField(1)
  String? content;
  @HiveField(2)
  String? evaluation;
  @HiveField(3)
  String? commonMistakes;
  @HiveField(4)
  String? nextHomework;
  @HiveField(5)
  String note;

  SessionLog({
    required this.date,
    this.content,
    this.evaluation,
    this.commonMistakes,
    this.nextHomework,
    required this.note,
  });
}
