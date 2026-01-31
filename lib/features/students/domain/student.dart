import 'package:isar/isar.dart';

part 'student.g.dart';

/// Data model representing a student being tracked by the tutor.
///
/// The model stores basic demographics as well as memorization and review
/// progress, notes and a history of session logs. Images may be stored
/// remotely (via Cloudinary) or locally.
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

/// Embedded model representing a single follow‑up session.
@embedded
class SessionLog {
  late DateTime date;
  late String content; // ما تم تسميعه.
  late String evaluation; // ممتاز/جيد/يحتاج تحسين.
  String? commonMistakes;
  String? nextHomework;
}