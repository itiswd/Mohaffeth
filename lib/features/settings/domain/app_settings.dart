import 'package:hive/hive.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 3)
class AppSettings extends HiveObject {
  @HiveField(0)
  int id;
  @HiveField(1)
  String themeMode;
  @HiveField(2)
  int accentColorIndex;
  @HiveField(3)
  int followUpDelayDays;
  @HiveField(4)
  String progressMethod;

  AppSettings({
    required this.id,
    required this.themeMode,
    required this.accentColorIndex,
    this.followUpDelayDays = 7,
    this.progressMethod = 'lastFollowUp',
  });
}
