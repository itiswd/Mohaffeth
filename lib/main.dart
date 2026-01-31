import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mohafeth/app/app.dart' as app;

import 'features/settings/domain/app_settings.dart';
import 'features/students/domain/student.dart';
import 'features/tips/domain/tip.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(StudentAdapter());
  Hive.registerAdapter(SessionLogAdapter());
  Hive.registerAdapter(TipAdapter());
  Hive.registerAdapter(AppSettingsAdapter());
  await Hive.openBox<Student>('students');
  await Hive.openBox<Tip>('tips');
  await Hive.openBox<AppSettings>('settings');
  await app.main();
}
