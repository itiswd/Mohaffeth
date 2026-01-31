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
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة جلسة متابعة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'ما تم تسميعه *'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: null,
                items: const [
                  DropdownMenuItem(value: 'ممتاز', child: Text('ممتاز')),
                  DropdownMenuItem(value: 'جيد', child: Text('جيد')),
                  DropdownMenuItem(
                    value: 'يحتاج تحسين',
                    child: Text('يحتاج تحسين'),
                  ),
                ],
                onChanged: (v) => evaluationController.text = v ?? '',
                decoration: const InputDecoration(labelText: 'التقييم *'),
                validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: mistakesController,
                decoration: const InputDecoration(labelText: 'أخطاء شائعة'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: homeworkController,
                decoration: const InputDecoration(
                  labelText: 'واجب الجلسة القادمة',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: _save, child: const Text('حفظ')),
            ],
          ),
        ),
      ),
    );
  }
}
