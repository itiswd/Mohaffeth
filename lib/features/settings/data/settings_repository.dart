import 'package:hive/hive.dart';

import '../domain/app_settings.dart';

/// Repository for reading and updating application settings stored in Isar.
///
/// Because there is only one settings record, all operations fetch or
/// update that single row. If no record exists the default settings
/// object is created on first access.
abstract class SettingsRepository {
  Future<AppSettings> getSettings();
  Future<void> saveSettings(AppSettings settings);
}

/// Concrete [SettingsRepository] backed by Isar.
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl();

  @override
  Future<AppSettings> getSettings() async {
    final box = Hive.box<AppSettings>('settings');
    final existing = box.get(0);
    if (existing != null) return existing;
    final defaultSettings = AppSettings(
      id: 0,
      themeMode: 'system',
      accentColorIndex: 0,
    );
    await box.put(0, defaultSettings);
    return defaultSettings;
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    final box = Hive.box<AppSettings>('settings');
    await box.put(0, settings);
  }
}
