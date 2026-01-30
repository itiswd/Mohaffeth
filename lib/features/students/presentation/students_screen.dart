import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohaffeth/features/students/presentation/add_edit_student_screen.dart';
import 'package:mohaffeth/features/students/presentation/student_details_screen.dart';

import 'students_providers.dart';

class StudentsScreen extends ConsumerWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentsAsync = ref.watch(studentsNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الطلاب (للمحفظ)')),
      body: studentsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('حدث خطأ: $e')),
        data: (students) => ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, i) {
            final s = students[i];
            Widget avatar;
            if (s.imageUrl != null && s.imageUrl!.isNotEmpty) {
              avatar = CachedNetworkImage(
                imageUrl: s.imageUrl!,
                imageBuilder: (ctx, img) => CircleAvatar(backgroundImage: img),
                placeholder: (ctx, _) =>
                    const CircleAvatar(child: Icon(Icons.person)),
                errorWidget: (ctx, _, _) =>
                    const CircleAvatar(child: Icon(Icons.error)),
              );
            } else if (s.localImagePath != null &&
                s.localImagePath!.isNotEmpty) {
              avatar = CircleAvatar(
                backgroundImage: FileImage(File(s.localImagePath!)),
              );
            } else {
              avatar = CircleAvatar(child: Text(s.name.characters.first));
            }
            return ListTile(
              leading: avatar,
              title: Text(s.name),
              subtitle: Text('العمر: ${s.age}'),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StudentDetailsScreen(student: s),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddEditStudentScreen()),
          );
        },
        tooltip: 'إضافة طالب جديد (للمحفظ)',
        child: const Icon(Icons.add),
      ),
    );
  }
}
