import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'add_edit_tip_screen.dart';
import 'tips_provider.dart';
import '../domain/tip.dart';

/// Screen for listing and managing memorisation tips.
///
/// The tutor can add new tips, edit existing ones or remove them. Each tip
/// records advice for a specific age range and contains separate text
/// directed at the student and the tutor. There is no student mode –
/// these are purely for the tutor's reference during sessions.
class TipsScreen extends ConsumerWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipsAsync = ref.watch(tipsNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('نصائح الحفظ (للمحفظ)')),
      body: tipsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('حدث خطأ: $e')),
        data: (tips) => tips.isEmpty
            ? const Center(child: Text('لا توجد نصائح بعد'))
            : ListView.builder(
                itemCount: tips.length,
                itemBuilder: (context, i) {
                  final Tip tip = tips[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    child: ListTile(
                      title: Text('الفئة العمرية: ${tip.ageRange}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('للطالب: ${tip.studentTip}'),
                          Text('للمحفظ: ${tip.sheikhTip}'),
                        ],
                      ),
                      isThreeLine: true,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            tooltip: 'تعديل النصيحة',
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => AddEditTipScreen(tip: tip),
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            tooltip: 'حذف النصيحة',
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('تأكيد الحذف'),
                                  content: const Text('هل تريد حذف هذه النصيحة؟'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, false),
                                      child: const Text('إلغاء'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: const Text('حذف'),
                                    ),
                                  ],
                                ),
                              );
                              if (confirm == true) {
                                await ref
                                    .read(tipsNotifierProvider.notifier)
                                    .delete(tip.id);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddEditTipScreen()),
          );
        },
        tooltip: 'إضافة نصيحة جديدة',
        child: const Icon(Icons.add),
      ),
    );
  }
}