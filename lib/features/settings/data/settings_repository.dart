import 'package:isar/isar.dart';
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
  final Isar isar;
  SettingsRepositoryImpl(this.isar);

  @override
  Future<AppSettings> getSettings() async {
    // Always return the single settings record or create a default one.
    final existing = await isar.appSettings.get(0);
    if (existing != null) return existing;
    // If no settings exist, create defaults and persist them.
    final defaultSettings = AppSettings();
    await isar.writeTxn(() async {
      await isar.appSettings.put(defaultSettings);
    });
    return defaultSettings;
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    await isar.writeTxn(() async {
      await isar.appSettings.put(settings);
    });
  }
}