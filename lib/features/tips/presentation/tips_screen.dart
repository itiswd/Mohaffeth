import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final ageTips = {
  '4-6': {
    'student': 'ابدأ بالحروف والكلمات البسيطة. اجعل الحفظ ممتعا وقصيرا.',
    'sheikh': 'استخدم التكرار والقصص. التشجيع أهم من التقييم.',
  },
  '7-9': {
    'student': 'قسم الحفظ لأجزاء صغيرة. كرر كثيرا وراجع يوميا.',
    'sheikh': 'تابع التقدم يوميا. حفز الطالب بالمكافآت البسيطة.',
  },
  '10-12': {
    'student': 'استخدم دفتر متابعة. راجع مع صديق أو أخ.',
    'sheikh': 'ركز على تصحيح التلاوة. شجع على المراجعة الجماعية.',
  },
  '13-15': {
    'student': 'حدد هدفا أسبوعيا. راجع ما سبق باستمرار.',
    'sheikh': 'ناقش مع الطالب أسباب التراجع. عزز الثقة بالنفس.',
  },
  '16+': {
    'student': 'نظم وقتك. استخدم تطبيقات المراجعة.',
    'sheikh': 'تابع الالتزام الذاتي. شجع على تعليم الآخرين.',
  },
};

class TipsScreen extends ConsumerWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabs = ageTips.keys.toList();
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('نصائح الحفظ'),
          bottom: TabBar(
            isScrollable: true,
            tabs: tabs.map((t) => Tab(text: 'العمر $t')).toList(),
          ),
        ),
        body: TabBarView(
          children: tabs.map((age) {
            final tips = ageTips[age]!;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.child_care),
                      title: const Text('نصيحة للطالب'),
                      subtitle: Text(tips['student']!),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.school),
                      title: const Text('نصيحة للشيخ'),
                      subtitle: Text(tips['sheikh']!),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
