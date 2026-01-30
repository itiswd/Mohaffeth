import 'package:isar/isar.dart';
part 'student.g.dart';

@collection
class Student {
  Id id = Isar.autoIncrement;
  late String name;
  late int age;
  String? imageUrl;
  String? localImagePath;
  String? memorizedUntil; // سورة/آية أو صفحة.
  String? reviewedUntil; // سورة/آية أو صفحة.
  String? notes;
  DateTime? lastFollowUp;
  List<SessionLog> sessionLogs = [];
}

@embedded
class SessionLog {
  late DateTime date;
  late String content; // ما تم تسميعه.
  late String evaluation; // ممتاز/جيد/يحتاج تحسين.
  String? commonMistakes;
  String? nextHomework;
}
