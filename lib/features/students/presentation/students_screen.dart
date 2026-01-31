import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/features/students/presentation/add_edit_student_screen.dart';
import 'package:mohafeth/features/students/presentation/student_details_screen.dart';

import 'students_providers.dart';

/// Screen for listing and managing students.
///
/// Only the tutor interacts with this screen: they can add, view,
/// edit or remove students. Students have no direct access to the app.
class StudentsScreen extends ConsumerWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentsAsync = ref.watch(studentsNotifierProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الطلاب'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      body: studentsAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (e, st) => Center(child: Text('حدث خطأ: $e')),
        data: (students) => students.isEmpty
            ? Center(
                child: Text(
                  'لا يوجد طلاب بعد',
                  style: theme.textTheme.titleLarge,
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                itemCount: students.length,
                itemBuilder: (context, i) {
                  final s = students[i];
                  Widget avatar;
                  if (s.imageUrl != null && s.imageUrl!.isNotEmpty) {
                    avatar = CachedNetworkImage(
                      imageUrl: s.imageUrl!,
                      imageBuilder: (ctx, img) =>
                          CircleAvatar(backgroundImage: img, radius: 28),
                      placeholder: (ctx, _) => const CircleAvatar(
                        child: Icon(CupertinoIcons.person),
                      ),
                      errorWidget: (ctx, _, __) => const CircleAvatar(
                        child: Icon(CupertinoIcons.exclamationmark_circle),
                      ),
                    );
                  } else if (s.localImagePath != null &&
                      s.localImagePath!.isNotEmpty) {
                    avatar = CircleAvatar(
                      backgroundImage: FileImage(File(s.localImagePath!)),
                      radius: 28,
                    );
                  } else {
                    avatar = CircleAvatar(
                      radius: 28,
                      child: Text(s.name.characters.first),
                    );
                  }
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      leading: avatar,
                      title: Text(s.name, style: theme.textTheme.titleMedium),
                      subtitle: Text(
                        'العمر: ${s.age}',
                        style: theme.textTheme.bodyMedium,
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => StudentDetailsScreen(student: s),
                          ),
                        );
                      },
                      trailing: IconButton(
                        icon: const Icon(CupertinoIcons.trash),
                        tooltip: 'حذف الطالب',
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('تأكيد الحذف'),
                              content: Text('هل تريد حذف الطالب ${s.name}?'),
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
                                .read(studentsNotifierProvider.notifier)
                                .delete(s.id);
                          }
                        },
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddEditStudentScreen()),
          );
        },
        tooltip: 'إضافة طالب جديد',
        icon: const Icon(CupertinoIcons.add),
        label: const Text('إضافة'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
