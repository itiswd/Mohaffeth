import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/features/settings/domain/app_settings.dart';
import 'package:mohafeth/features/settings/settings_providers.dart';

/// Screen allowing the tutor to configure application settings.
///
/// The available options include:
/// * Follow‑up delay in days – number of days without a session after which
///   a student is considered overdue.
/// * Progress calculation method – algorithm used to determine who is
///   leading the group.
/// * Theme mode – choose between system, light or dark appearance.
/// * Accent colour – select from a fixed palette of colours.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late TextEditingController delayController;
  String? progressMethod;
  String? themeMode;
  int accentIndex = 0;

  @override
  void initState() {
    super.initState();
    final settings = ref
        .read(settingsNotifierProvider)
        .maybeWhen(data: (s) => s, orElse: () => null);
    delayController = TextEditingController(
      text: settings?.followUpDelayDays.toString() ?? '7',
    );
    progressMethod = settings?.progressMethod ?? 'lastFollowUp';
    themeMode = settings?.themeMode ?? 'system';
    accentIndex = settings?.accentColorIndex ?? 0;
  }

  @override
  void dispose() {
    delayController.dispose();
    super.dispose();
  }

  void _save() async {
    final int? delay = int.tryParse(delayController.text.trim());
    if (delay == null || delay <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('يرجى إدخال عدد أيام صالح')));
      return;
    }
    final settings =
        AppSettings(id: 0, themeMode: 'system', accentColorIndex: 0)
          ..id = 0
          ..followUpDelayDays = delay
          ..progressMethod = progressMethod ?? 'lastFollowUp'
          ..themeMode = themeMode ?? 'system'
          ..accentColorIndex = accentIndex;
    await ref.read(settingsNotifierProvider.notifier).update(settings);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تم حفظ الإعدادات')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsAsync = ref.watch(settingsNotifierProvider);
    return settingsAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CupertinoActivityIndicator())),
      error: (e, st) =>
          Scaffold(body: Center(child: Text('خطأ في تحميل الإعدادات: $e'))),
      data: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('الإعدادات'),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          centerTitle: true,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                color: theme.colorScheme.surface,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.time,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'عدد أيام التأخر في المتابعة',
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: delayController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(CupertinoIcons.calendar),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.chart_bar,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'طريقة حساب التقدم',
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: progressMethod,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            CupertinoIcons.arrow_2_squarepath,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'lastFollowUp',
                            child: Text('حسب آخر متابعة'),
                          ),
                          DropdownMenuItem(
                            value: 'sessionCount',
                            child: Text('حسب عدد الجلسات'),
                          ),
                        ],
                        onChanged: (v) => setState(() => progressMethod = v),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.paintbrush,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'الوضع الافتراضي للتطبيق',
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: themeMode,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(CupertinoIcons.moon),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'system',
                            child: Text('وضع النظام'),
                          ),
                          DropdownMenuItem(
                            value: 'light',
                            child: Text('وضع فاتح'),
                          ),
                          DropdownMenuItem(
                            value: 'dark',
                            child: Text('وضع داكن'),
                          ),
                        ],
                        onChanged: (v) => setState(() => themeMode = v),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.color_filter,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'لون التمييز',
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(5, (index) {
                          final colors = [
                            Colors.teal,
                            Colors.blue,
                            Colors.green,
                            Colors.deepOrange,
                            Colors.purple,
                          ];
                          final color = colors[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              onTap: () => setState(() => accentIndex = index),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: accentIndex == index
                                        ? theme.colorScheme.primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            backgroundColor: theme.colorScheme.primary,
                            foregroundColor: theme.colorScheme.onPrimary,
                            elevation: 2,
                          ),
                          onPressed: _save,
                          icon: const Icon(CupertinoIcons.check_mark),
                          label: Text(
                            'حفظ',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
