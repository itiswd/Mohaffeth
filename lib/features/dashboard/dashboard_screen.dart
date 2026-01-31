import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/features/settings/settings_providers.dart';
import 'package:mohafeth/features/students/domain/student.dart';
import 'package:mohafeth/features/students/presentation/students_providers.dart';

/// Overview screen summarising the state of the memorisation group.
///
/// Displays the total number of students, those overdue for follow‑up and
/// highlights students showing the best progress according to the selected
/// settings. The intent is to give the tutor a quick snapshot without
/// requiring them to dive into each student record.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentsAsync = ref.watch(studentsNotifierProvider);
    final settingsAsync = ref.watch(settingsNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('الرئيسية (للمحفظ)')),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('خطأ في الإعدادات: $e')),
        data: (settings) {
          return studentsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Center(child: Text('خطأ في تحميل الطلاب: $e')),
            data: (students) {
              final now = DateTime.now();
              // Students overdue for follow‑up.
              final overdue = students.where((s) {
                if (s.lastFollowUp == null) return true;
                final diff = now.difference(s.lastFollowUp!).inDays;
                return diff >= settings.followUpDelayDays;
              }).toList();
              // Determine top students by selected progress method.
              List<Student> sorted;
              switch (settings.progressMethod) {
                case 'sessionCount':
                  sorted = [...students]
                    ..sort(
                      (a, b) =>
                          b.sessionLogs.length.compareTo(a.sessionLogs.length),
                    );
                  break;
                case 'lastFollowUp':
                default:
                  sorted = [...students]
                    ..sort((a, b) {
                      final aDiff = a.lastFollowUp == null
                          ? double.infinity
                          : now.difference(a.lastFollowUp!).inDays.toDouble();
                      final bDiff = b.lastFollowUp == null
                          ? double.infinity
                          : now.difference(b.lastFollowUp!).inDays.toDouble();
                      return aDiff.compareTo(bDiff);
                    });
              }
              final topStudents = sorted.take(3).toList();
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Summary cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _SummaryCard(
                        label: 'إجمالي الطلاب',
                        value: students.length.toString(),
                        color: Theme.of(context).colorScheme.primary,
                        icon: Icons.group,
                      ),
                      _SummaryCard(
                        label: 'منتظر متابعة',
                        value: overdue.length.toString(),
                        color: Theme.of(context).colorScheme.secondary,
                        icon: Icons.schedule,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Overdue list
                  if (overdue.isNotEmpty) ...[
                    Text(
                      'الطلاب المتأخرون',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...overdue.map(
                      (s) => ListTile(
                        leading: const Icon(Icons.warning),
                        title: Text(s.name),
                        subtitle: Text(
                          'آخر متابعة: ${s.lastFollowUp != null ? s.lastFollowUp!.toString().split(" ")[0] : "لا توجد"}',
                        ),
                      ),
                    ),
                    const Divider(height: 32),
                  ],
                  // Top progress list
                  if (topStudents.isNotEmpty) ...[
                    Text(
                      'أفضل الطلاب',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...topStudents.map((s) {
                      String subtitle;
                      if (settings.progressMethod == 'sessionCount') {
                        subtitle = 'عدد الجلسات: ${s.sessionLogs.length}';
                      } else {
                        final diff = s.lastFollowUp == null
                            ? 'لا يوجد'
                            : '${now.difference(s.lastFollowUp!).inDays} يوم';
                        subtitle = 'آخر متابعة منذ: $diff';
                      }
                      return ListTile(
                        leading: const Icon(Icons.star),
                        title: Text(s.name),
                        subtitle: Text(subtitle),
                      );
                    }),
                  ],
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Card widget used in the dashboard summary row.
class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withAlpha(25),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
