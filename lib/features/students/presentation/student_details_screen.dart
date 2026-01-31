import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/features/students/presentation/add_edit_student_screen.dart';

import '../domain/student.dart';
import 'add_session_log_screen.dart';
import 'students_providers.dart';

/// Screen displaying details for a single student.
///
/// Shows demographic information, progress markers and the log of
/// follow‑up sessions. The tutor can add new sessions, edit the
/// student's information or delete the student entirely.
class StudentDetailsScreen extends ConsumerWidget {
  final Student student;
  const StudentDetailsScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          student.name,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.pencil),
            tooltip: 'تعديل بيانات الطالب',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => AddEditStudentScreen(student: student),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(CupertinoIcons.trash),
            tooltip: 'حذف الطالب',
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('تأكيد الحذف'),
                  content: Text('هل تريد حذف الطالب ${student.name}?'),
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
                    .delete(student.id);
                if (context.mounted) Navigator.pop(context);
              }
            },
          ),
        ],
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
                  children: [
                    CircleAvatar(
                      radius: 54,
                      backgroundColor: theme.colorScheme.primary.withOpacity(
                        0.08,
                      ),
                      backgroundImage:
                          student.imageUrl != null &&
                              student.imageUrl!.isNotEmpty
                          ? NetworkImage(student.imageUrl!)
                          : (student.localImagePath != null &&
                                    student.localImagePath!.isNotEmpty
                                ? FileImage(File(student.localImagePath!))
                                      as ImageProvider
                                : null),
                      child:
                          (student.imageUrl == null &&
                              (student.localImagePath == null ||
                                  student.localImagePath!.isEmpty))
                          ? Text(
                              student.name.characters.first,
                              style: theme.textTheme.displaySmall,
                            )
                          : null,
                    ),
                    const SizedBox(height: 24),
                    ListTile(
                      leading: const Icon(CupertinoIcons.person),
                      title: Text('الاسم', style: theme.textTheme.labelMedium),
                      subtitle: Text(
                        student.name,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    ListTile(
                      leading: const Icon(CupertinoIcons.calendar),
                      title: Text('العمر', style: theme.textTheme.labelMedium),
                      subtitle: Text(
                        '${student.age}',
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    if (student.memorizedUntil != null &&
                        student.memorizedUntil!.isNotEmpty)
                      ListTile(
                        leading: const Icon(CupertinoIcons.book),
                        title: Text(
                          'حافظ حتى',
                          style: theme.textTheme.labelMedium,
                        ),
                        subtitle: Text(
                          student.memorizedUntil!,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    if (student.reviewedUntil != null &&
                        student.reviewedUntil!.isNotEmpty)
                      ListTile(
                        leading: const Icon(CupertinoIcons.bookmark),
                        title: Text(
                          'يراجع حتى',
                          style: theme.textTheme.labelMedium,
                        ),
                        subtitle: Text(
                          student.reviewedUntil!,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    if (student.notes != null && student.notes!.isNotEmpty)
                      ListTile(
                        leading: const Icon(
                          CupertinoIcons.pencil_ellipsis_rectangle,
                        ),
                        title: Text(
                          'ملاحظات',
                          style: theme.textTheme.labelMedium,
                        ),
                        subtitle: Text(
                          student.notes!,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    if (student.lastFollowUp != null)
                      ListTile(
                        leading: const Icon(CupertinoIcons.time),
                        title: Text(
                          'آخر متابعة',
                          style: theme.textTheme.labelMedium,
                        ),
                        subtitle: Text(
                          student.lastFollowUp!.toString().split(" ")[0],
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    const Divider(height: 32),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'سجل الجلسات',
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    ...student.sessionLogs.map(
                      (log) => Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        child: ListTile(
                          leading: const Icon(CupertinoIcons.doc_text),
                          title: Text(
                            'التاريخ: ${log.date.toString().split(" ")[0]}',
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (log.content != null &&
                                  log.content!.isNotEmpty)
                                Text('ما تم تسميعه: ${log.content}'),
                              if (log.evaluation != null &&
                                  log.evaluation!.isNotEmpty)
                                Text('التقييم: ${log.evaluation}'),
                              if (log.commonMistakes != null &&
                                  log.commonMistakes!.isNotEmpty)
                                Text('أخطاء شائعة: ${log.commonMistakes}'),
                              if (log.nextHomework != null &&
                                  log.nextHomework!.isNotEmpty)
                                Text(
                                  'واجب الجلسة القادمة: ${log.nextHomework}',
                                ),
                            ],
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final log = await Navigator.of(context).push<SessionLog>(
            MaterialPageRoute(
              builder: (_) => AddSessionLogScreen(student: student),
            ),
          );
          if (log != null) {
            await ref
                .read(studentsNotifierProvider.notifier)
                .repo
                .addSessionLog(student.id, log);
            if (context.mounted) Navigator.pop(context);
          }
        },
        icon: const Icon(CupertinoIcons.add),
        label: const Text('إضافة جلسة'),
      ),
    );
  }
}
