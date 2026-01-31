import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/student.dart';

/// Screen for recording a new follow‑up session with a student.
///
/// The tutor specifies what was recited, an evaluation, common mistakes
/// and the homework for the next session. On successful save, the
/// [SessionLog] is returned to the caller.
class AddSessionLogScreen extends ConsumerStatefulWidget {
  final Student student;
  const AddSessionLogScreen({super.key, required this.student});

  @override
  ConsumerState<AddSessionLogScreen> createState() =>
      _AddSessionLogScreenState();
}

class _AddSessionLogScreenState extends ConsumerState<AddSessionLogScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController contentController;
  late TextEditingController evaluationController;
  late TextEditingController mistakesController;
  late TextEditingController homeworkController;

  @override
  void initState() {
    super.initState();
    contentController = TextEditingController();
    evaluationController = TextEditingController();
    mistakesController = TextEditingController();
    homeworkController = TextEditingController();
  }

  @override
  void dispose() {
    contentController.dispose();
    evaluationController.dispose();
    mistakesController.dispose();
    homeworkController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState?.validate() ?? false) {
      final log = SessionLog(date: DateTime.now(), note: '');
      log.content = contentController.text.trim();
      log.evaluation = evaluationController.text.trim();
      log.commonMistakes = mistakesController.text.trim();
      log.nextHomework = homeworkController.text.trim();
      Navigator.pop(context, log);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة جلسة متابعة'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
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
                      TextFormField(
                        controller: contentController,
                        decoration: InputDecoration(
                          labelText: 'ما تم تسميعه *',
                          prefixIcon: const Icon(CupertinoIcons.book),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: null,
                        items: const [
                          DropdownMenuItem(
                            value: 'ممتاز',
                            child: Text('ممتاز'),
                          ),
                          DropdownMenuItem(value: 'جيد', child: Text('جيد')),
                          DropdownMenuItem(
                            value: 'يحتاج تحسين',
                            child: Text('يحتاج تحسين'),
                          ),
                        ],
                        onChanged: (v) => evaluationController.text = v ?? '',
                        decoration: InputDecoration(
                          labelText: 'التقييم *',
                          prefixIcon: const Icon(CupertinoIcons.star),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'مطلوب' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: mistakesController,
                        decoration: InputDecoration(
                          labelText: 'أخطاء شائعة',
                          prefixIcon: const Icon(
                            CupertinoIcons.exclamationmark_triangle,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: homeworkController,
                        decoration: InputDecoration(
                          labelText: 'واجب الجلسة القادمة',
                          prefixIcon: const Icon(CupertinoIcons.pencil_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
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
                          icon: const Icon(CupertinoIcons.check_mark),
                          label: Text(
                            'حفظ',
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
