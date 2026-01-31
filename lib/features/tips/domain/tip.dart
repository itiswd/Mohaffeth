import 'package:isar/isar.dart';

part 'tip.g.dart';

/// Data model representing a memorization tip.
///
/// Each tip targets a specific age range and contains separate advice for
/// students and tutors. Tips are authored and managed solely by the tutor.
@collection
class Tip {
  Id id = Isar.autoIncrement;
  late String ageRange;
  String studentTip = '';
  String sheikhTip = '';
}