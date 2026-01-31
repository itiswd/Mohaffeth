import 'dart:io';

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
    return Scaffold(
      appBar: AppBar(
        title: Text(student.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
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
            icon: const Icon(Icons.delete),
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundImage: student.imageUrl != null &&
                      student.imageUrl!.isNotEmpty
                  ? NetworkImage(student.imageUrl!)
                  : (student.localImagePath != null &&
                          student.localImagePath!.isNotEmpty
                      ? FileImage(File(student.localImagePath!))
                          as ImageProvider
                      : null),
              child: (student.imageUrl == null &&
                      (student.localImagePath == null ||
                          student.localImagePath!.isEmpty))
                  ? Text(student.name.characters.first)
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'الاسم: ${student.name}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text('العمر: ${student.age}'),
          if (student.memorizedUntil != null &&
              student.memorizedUntil!.isNotEmpty)
            Text('حافظ حتى: ${student.memorizedUntil}'),
          if (student.reviewedUntil != null &&
              student.reviewedUntil!.isNotEmpty)
            Text('يراجع حتى: ${student.reviewedUntil}'),
          if (student.notes != null && student.notes!.isNotEmpty)
            Text('ملاحظات: ${student.notes}'),
          if (student.lastFollowUp != null)
            Text(
              'آخر متابعة: ${student.lastFollowUp!.toString().split(" ")[0]}',
            ),
          const Divider(height: 32),
          Text('سجل الجلسات', style: Theme.of(context).textTheme.titleMedium),
          ...student.sessionLogs.map(
            (log) => Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text('التاريخ: ${log.date.toString().split(" ")[0]}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ما تم تسميعه: ${log.content}'),
                    Text('التقييم: ${log.evaluation}'),
                    if (log.commonMistakes != null &&
                        log.commonMistakes!.isNotEmpty)
                      Text('أخطاء شائعة: ${log.commonMistakes}'),
                    if (log.nextHomework != null &&
                        log.nextHomework!.isNotEmpty)
                      Text('واجب الجلسة القادمة: ${log.nextHomework}'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final log = await Navigator.of(context).push<SessionLog>(
            MaterialPageRoute(
              builder: (_) => AddSessionLogScreen(student: student),
            ),
          );
          if (log != null) {
            // Add the session to the student in the database and update last follow‑up
            await ref
                .read(studentsNotifierProvider.notifier)
                .repo
                .addSessionLog(student.id, log);
            if (context.mounted) Navigator.pop(context);
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('إضافة جلسة'),
      ),
    );
  }
}