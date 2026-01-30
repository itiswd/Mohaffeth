import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohaffeth/features/students/presentation/students_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentsAsync = ref.watch(studentsNotifierProvider);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: studentsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('حدث خطأ: $e')),
        data: (students) {
          final now = DateTime.now();
          final cutoff = now.subtract(const Duration(days: 7));
          final needFollowUp = students.where((s) {
            final last = s.lastFollowUp;
            return last == null || last.isBefore(cutoff);
          }).toList();
          final recent = students
              .where(
                (s) => s.lastFollowUp != null && !s.lastFollowUp!.isBefore(cutoff),
              )
              .toList();
          recent.sort((a, b) => b.lastFollowUp!.compareTo(a.lastFollowUp!));
          final bestThisWeek = recent.isNotEmpty ? recent.first.name : '-';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.people),
                  title: const Text('إجمالي الطلاب'),
                  subtitle: Text(students.length.toString()),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.warning),
                  title: const Text('طلاب يحتاجون متابعة'),
                  subtitle: Text(needFollowUp.length.toString()),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.star),
                  title: const Text('أفضل تقدم هذا الأسبوع'),
                  subtitle: Text(bestThisWeek),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('تذكيرات سريعة'),
                  subtitle: Text(
                    needFollowUp.isEmpty
                        ? 'لا توجد تذكيرات حاليا'
                        : 'لديك ${needFollowUp.length} طالب يحتاج متابعة',
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
