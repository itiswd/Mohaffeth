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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null ? 'إضافة طالب جديد' : 'تعديل بيانات الطالب',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final picked = await ImagePickerHelper.pickImage(
                            context,
                          );
                          if (picked != null)
                            setState(() => imageFile = picked);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: theme.colorScheme.primary.withOpacity(
                                  0.15,
                                ),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 54,
                            backgroundColor: theme.colorScheme.primary
                                .withOpacity(0.08),
                            backgroundImage: imageFile != null
                                ? FileImage(imageFile!)
                                : null,
                            child: imageFile == null
                                ? Icon(
                                    Icons.camera_alt,
                                    size: 40,
                                    color: theme.colorScheme.primary,
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'اسم الطالب *',
                          prefixIcon: const Icon(Icons.person_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'العمر *',
                          prefixIcon: const Icon(Icons.cake_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: memorizedController,
                        decoration: InputDecoration(
                          labelText: 'حافظ حتى (سورة/آية أو صفحة)',
                          prefixIcon: const Icon(Icons.bookmark_border),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: reviewedController,
                        decoration: InputDecoration(
                          labelText: 'يراجع حتى (سورة/آية أو صفحة)',
                          prefixIcon: const Icon(Icons.menu_book_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: notesController,
                        decoration: InputDecoration(
                          labelText: 'ملاحظات للشيخ',
                          prefixIcon: const Icon(Icons.sticky_note_2_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        minLines: 1,
                        maxLines: 3,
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
                          icon: Icon(
                            widget.student == null ? Icons.add : Icons.save,
                          ),
                          label: Text(
                            widget.student == null
                                ? 'إضافة الطالب'
                                : 'تحديث البيانات',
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
