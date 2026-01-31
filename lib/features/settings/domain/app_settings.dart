import 'package:isar/isar.dart';

part 'app_settings.g.dart';

/// Persistent application settings controlled by the tutor.
///
/// This collection stores global configuration for the entire app. There
/// should only ever be a single [AppSettings] record in the database.
///
/// Fields include:
/// * [followUpDelayDays] – number of days after which a student is
///   considered overdue for a follow‑up. Defaults to 7.
/// * [progressMethod] – algorithm used to pick the "best" students on the
///   dashboard. Accepted values: `lastFollowUp` (students with the most
///   recent follow‑up are considered ahead) and `sessionCount`
///   (students with more logged sessions rank higher). Defaults to
///   `lastFollowUp`.
/// * [themeMode] – preferred appearance for the UI: `system`, `light` or
///   `dark`. Defaults to `system`.
/// * [accentColorIndex] – index into a fixed palette of accent colours.
///   This index is used by [MohafethApp] to pick the accent colour.
@collection
class AppSettings {
  /// Always persist settings with a constant id so there is only one row.
  Id id = Isar.autoIncrement;

  /// Number of days before a student is considered overdue for follow‑up.
  int followUpDelayDays = 7;

  /// Preferred progress calculation method.
  /// See class documentation for allowed values.
  String progressMethod = 'lastFollowUp';

  /// Preferred theme mode (`system`, `light`, `dark`).
  String themeMode = 'system';

  /// Index of the selected accent colour in a predefined palette.
  int accentColorIndex = 0;
}
