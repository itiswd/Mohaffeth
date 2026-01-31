import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/core/utils/image_picker_helper.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/network/cloudinary_service.dart';
import '../domain/student.dart';
import 'students_providers.dart';

/// Screen to add or edit a student.
///
/// The tutor can capture a photo (saved via Cloudinary or locally), enter
/// demographic info, record memorization/review progress and notes.
class AddEditStudentScreen extends ConsumerStatefulWidget {
  final Student? student;
  const AddEditStudentScreen({super.key, this.student});

  @override
  ConsumerState<AddEditStudentScreen> createState() =>
      _AddEditStudentScreenState();
}

class _AddEditStudentScreenState extends ConsumerState<AddEditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController memorizedController;
  late TextEditingController reviewedController;
  late TextEditingController notesController;
  File? imageFile;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.student?.name ?? '');
    ageController = TextEditingController(
      text: widget.student?.age.toString() ?? '',
    );
    memorizedController = TextEditingController(
      text: widget.student?.memorizedUntil ?? '',
    );
    reviewedController = TextEditingController(
      text: widget.student?.reviewedUntil ?? '',
    );
    notesController = TextEditingController(text: widget.student?.notes ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    memorizedController.dispose();
    reviewedController.dispose();
    notesController.dispose();
    super.dispose();
  }

  /// Persist the student to the database (insert or update) and upload
  /// the selected image if present.
  void _save() async {
    if (_formKey.currentState?.validate() ?? false) {
      final student = widget.student ?? Student(id: 0, name: '', age: 0);
      student.name = nameController.text.trim();
      student.age = int.tryParse(ageController.text.trim()) ?? 0;
      student.memorizedUntil = memorizedController.text.trim();
      student.reviewedUntil = reviewedController.text.trim();
      student.notes = notesController.text.trim();
      student.lastFollowUp = DateTime.now();
      // Handle image upload or local storage
      if (imageFile != null) {
        final cloudinary = CloudinaryService();
        final url = await cloudinary.uploadImage(imageFile!);
        if (url != null) {
          student.imageUrl = url;
          student.localImagePath = null;
        } else {
          final dir = await getApplicationDocumentsDirectory();
          final localPath =
              '${dir.path}/student_${DateTime.now().millisecondsSinceEpoch}.jpg';
          await imageFile!.copy(localPath);
          student.localImagePath = localPath;
        }
      }
      if (widget.student == null) {
        await ref.read(studentsNotifierProvider.notifier).add(student);
      } else {
        await ref.read(studentsNotifierProvider.notifier).update(student);
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null
              ? 'إضافة طالب (للمحفظ)'
              : 'تعديل بيانات طالب (للمحفظ)',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Student image selector
              GestureDetector(
                onTap: () async {
                  final picked = await ImagePickerHelper.pickImage(context);
                  if (picked != null) setState(() => imageFile = picked);
                },
                child: CircleAvatar(
                  radius: 48,
                  backgroundImage: imageFile != null
                      ? FileImage(imageFile!)
                      : null,
                  child: imageFile == null
                      ? const Icon(Icons.camera_alt, size: 40)
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'اسم الطالب (للمحفظ) *',
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'العمر *'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: memorizedController,
                decoration: const InputDecoration(
                  labelText: 'حافظ حتى (سورة/آية أو صفحة)',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: reviewedController,
                decoration: const InputDecoration(
                  labelText: 'يراجع حتى (سورة/آية أو صفحة)',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: notesController,
                decoration: const InputDecoration(labelText: 'ملاحظات للشيخ'),
                minLines: 1,
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                child: Text(
                  widget.student == null ? 'إضافة (للمحفظ)' : 'تحديث (للمحفظ)',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
