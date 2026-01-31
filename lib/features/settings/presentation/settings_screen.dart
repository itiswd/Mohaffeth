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
    final settings = ref.read(settingsNotifierProvider).maybeWhen(
          data: (s) => s,
          orElse: () => null,
        );
    delayController = TextEditingController(
        text: settings?.followUpDelayDays.toString() ?? '7');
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال عدد أيام صالح')),
      );
      return;
    }
    final settings = AppSettings()
      ..id = 0
      ..followUpDelayDays = delay
      ..progressMethod = progressMethod ?? 'lastFollowUp'
      ..themeMode = themeMode ?? 'system'
      ..accentColorIndex = accentIndex;
    await ref.read(settingsNotifierProvider.notifier).update(settings);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ الإعدادات')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(settingsNotifierProvider);
    return settingsAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, st) => Scaffold(
        body: Center(child: Text('خطأ في تحميل الإعدادات: $e')),
      ),
      data: (_) => Scaffold(
        appBar: AppBar(title: const Text('الإعدادات (للمحفظ)')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // Follow‑up delay
              TextFormField(
                controller: delayController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'عدد أيام التأخر في المتابعة',
                ),
              ),
              const SizedBox(height: 24),
              // Progress method
              DropdownButtonFormField<String>(
                value: progressMethod,
                decoration: const InputDecoration(
                  labelText: 'طريقة حساب التقدم',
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
              // Theme mode
              DropdownButtonFormField<String>(
                value: themeMode,
                decoration: const InputDecoration(
                  labelText: 'الوضع الافتراضي للتطبيق',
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
              // Accent colour selector
              Text('لون التمييز'),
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
                                ? Colors.black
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
              ElevatedButton(
                onPressed: _save,
                child: const Text('حفظ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}