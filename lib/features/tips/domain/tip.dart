import 'package:hive/hive.dart';

part 'tip.g.dart';

@HiveType(typeId: 2)
class Tip extends HiveObject {
  @HiveField(0)
  int id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String content;
  @HiveField(3)
  DateTime createdAt;
  @HiveField(4)
  String ageRange;
  @HiveField(5)
  String studentTip;
  @HiveField(6)
  String sheikhTip;

  Tip({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    this.ageRange = '',
    this.studentTip = '',
    this.sheikhTip = '',
  });
}
