import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:mohafeth/app/routing/main_navigation.dart';
import 'package:mohafeth/app/theme/app_theme.dart';
import 'package:mohafeth/features/settings/domain/app_settings.dart';
import 'package:mohafeth/features/settings/settings_providers.dart';
import 'package:mohafeth/features/students/domain/student.dart';
import 'package:mohafeth/features/students/presentation/students_providers.dart';
import 'package:mohafeth/features/tips/domain/tip.dart';
import 'package:path_provider/path_provider.dart';

/// Main initialization function for the Mohafeth application.
///
/// This function ensures that Flutter bindings are initialized, loads
/// environment variables, opens the Isar database with all required
/// collections, and runs the application wrapped in a [ProviderScope].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // dotenv لم يعد مطلوبًا
  final dir = await getApplicationDocumentsDirectory();
  // Open Isar with all collections used in the app. New collections
  // should be added here when introduced.
  final isar = await Isar.open([
    StudentSchema,
    TipSchema,
    AppSettingsSchema,
  ], directory: dir.path);
  runApp(
    ProviderScope(
      overrides: [isarProvider.overrideWithValue(isar)],
      child: const MohafethApp(),
    ),
  );
}

/// Root widget for the Mohafeth application.
///
/// Uses a [ConsumerWidget] so it can reactively update the theme and
/// other top‑level configuration based on changes in [AppSettings].
class MohafethApp extends ConsumerWidget {
  const MohafethApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsNotifierProvider);
    return settingsAsync.when(
      loading: () => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (e, st) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: Text('خطأ في تحميل الإعدادات: $e'))),
      ),
      data: (settings) {
        // Determine theme mode from settings
        ThemeMode themeMode;
        switch (settings.themeMode) {
          case 'light':
            themeMode = ThemeMode.light;
            break;
          case 'dark':
            themeMode = ThemeMode.dark;
            break;
          default:
            themeMode = ThemeMode.system;
        }
        // Determine accent color from a predefined palette
        final palette = <Color>[
          Colors.teal,
          Colors.blue,
          Colors.green,
          Colors.deepOrange,
          Colors.purple,
        ];
        final accentColor = palette[settings.accentColorIndex % palette.length];
        // Build light and dark themes based on the selected accent
        final lightTheme = AppTheme.lightTheme.copyWith(
          colorScheme: ColorScheme.fromSeed(seedColor: accentColor),
        );
        final darkTheme = AppTheme.darkTheme.copyWith(
          colorScheme: ColorScheme.fromSeed(
            seedColor: accentColor,
            brightness: Brightness.dark,
          ),
        );
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'مُحَفِّظُ',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeMode,
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          // Ensure the UI is rendered right‑to‑left for Arabic.
          builder: (context, child) =>
              Directionality(textDirection: TextDirection.rtl, child: child!),
          home: const MainNavigation(),
        );
      },
    );
  }
}
