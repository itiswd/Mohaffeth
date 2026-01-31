import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/tip.dart';
import 'tips_provider.dart';

/// Screen for creating or editing a memorization tip.
class AddEditTipScreen extends ConsumerStatefulWidget {
  final Tip? tip;
  const AddEditTipScreen({super.key, this.tip});

  @override
  ConsumerState<AddEditTipScreen> createState() => _AddEditTipScreenState();
}

class _AddEditTipScreenState extends ConsumerState<AddEditTipScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController ageController;
  late TextEditingController studentController;
  late TextEditingController sheikhController;

  @override
  void initState() {
    super.initState();
    ageController = TextEditingController(text: widget.tip?.ageRange ?? '');
    studentController = TextEditingController(
      text: widget.tip?.studentTip ?? '',
    );
    sheikhController = TextEditingController(text: widget.tip?.sheikhTip ?? '');
  }

  @override
  void dispose() {
    ageController.dispose();
    studentController.dispose();
    sheikhController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState?.validate() ?? false) {
      final tip =
          widget.tip ??
          Tip(
            id: DateTime.now().millisecondsSinceEpoch,
            title: '',
            content: '',
            createdAt: DateTime.now(),
          );
      tip.ageRange = ageController.text.trim();
      tip.studentTip = studentController.text.trim();
      tip.sheikhTip = sheikhController.text.trim();
      if (widget.tip == null) {
        await ref.read(tipsNotifierProvider.notifier).add(tip);
      } else {
        await ref.read(tipsNotifierProvider.notifier).update(tip);
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tip == null ? 'إضافة نصيحة' : 'تعديل نصيحة'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'الفئة العمرية *'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: studentController,
                decoration: const InputDecoration(labelText: 'نصيحة للطالب *'),
                minLines: 1,
                maxLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: sheikhController,
                decoration: const InputDecoration(labelText: 'نصيحة للمحفظ *'),
                minLines: 1,
                maxLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                child: Text(widget.tip == null ? 'إضافة' : 'تحديث'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
