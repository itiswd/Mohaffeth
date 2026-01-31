import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/settings_repository.dart';
import 'domain/app_settings.dart';

/// Provider for the settings repository.
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  // سيتم تعديل SettingsRepositoryImpl ليستخدم Hive
  return SettingsRepositoryImpl();
});

/// Notifier that exposes [AppSettings] and allows updates. Uses
/// [AsyncValue] to represent the loading/error state when initially
/// reading settings from the database.
class SettingsNotifier extends StateNotifier<AsyncValue<AppSettings>> {
  final SettingsRepository repo;
  SettingsNotifier(this.repo) : super(const AsyncValue.loading()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final settings = await repo.getSettings();
      state = AsyncValue.data(settings);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Persist an updated settings object and refresh state.
  Future<void> update(AppSettings settings) async {
    state = AsyncValue.data(settings);
    await repo.saveSettings(settings);
  }
}

/// Provider exposing the settings notifier.
final settingsNotifierProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<AppSettings>>((ref) {
      final repo = ref.watch(settingsRepositoryProvider);
      return SettingsNotifier(repo);
    });
