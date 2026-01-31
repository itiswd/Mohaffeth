import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mohafeth/app/app.dart' as app;

import 'features/settings/domain/app_settings.dart';
import 'features/students/domain/student.dart';
import 'features/tips/domain/tip.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(StudentAdapter());
  Hive.registerAdapter(SessionLogAdapter());
  Hive.registerAdapter(TipAdapter());
  Hive.registerAdapter(AppSettingsAdapter());
  await Hive.openBox<Student>('students');
  await Hive.openBox<Tip>('tips');
  final tipsBox = Hive.box<Tip>('tips');
  if (tipsBox.isEmpty) {
    final now = DateTime.now();
    final defaultTips = [
      Tip(
        id: 1,
        title: 'ابدأ بالحفظ في الصغر',
        content:
            'كلما بدأ الطالب في سن مبكرة، كان الحفظ أسهل وأكثر رسوخًا بحسب الدراسات التربوية.',
        createdAt: now,
        ageRange: '6-10',
        studentTip: 'خصص وقتًا ثابتًا يوميًا للحفظ وابدأ بالسور القصيرة.',
        sheikhTip:
            'شجع الطالب على التكرار وامنحه جوائز بسيطة. استخدم أسلوب التشجيع اللفظي والمكافآت الرمزية.',
      ),
      Tip(
        id: 2,
        title: 'المراجعة الدورية',
        content:
            'المراجعة المنتظمة تثبت الحفظ وتمنع النسيان. تشير الأبحاث إلى أن التكرار الدوري هو سر التثبيت.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip: 'راجع ما حفظته كل أسبوع، وخصص يومًا للمراجعة فقط.',
        sheikhTip: 'ضع خطة مراجعة أسبوعية لكل طالب، وركز على نقاط الضعف.',
      ),
      Tip(
        id: 3,
        title: 'الاستماع للقرآن',
        content:
            'الاستماع المتكرر للآيات يساعد على الحفظ الصحيح ويعزز النطق السليم، كما أثبتت دراسات الذاكرة السمعية.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip:
            'استمع لتلاوة السورة قبل الحفظ وبعده، وقلد القارئ في النطق.',
        sheikhTip:
            'شجع الطلاب على الاستماع لتلاوات متنوعة، وخصص وقتًا للاستماع الجماعي.',
      ),
      Tip(
        id: 4,
        title: 'تقسيم الحفظ إلى مقاطع صغيرة',
        content:
            'تقسيم النصوص الكبيرة إلى مقاطع صغيرة يسهل الحفظ ويقلل من التشتت الذهني، حسب خبراء التعليم.',
        createdAt: now,
        ageRange: '8-18',
        studentTip: 'احفظ 3-5 آيات في كل جلسة ثم كررها عدة مرات.',
        sheikhTip:
            'ساعد الطالب في تقسيم السورة إلى مقاطع منطقية، وراجع كل مقطع منفردًا.',
      ),
      Tip(
        id: 5,
        title: 'الربط بالمعنى والتفسير',
        content:
            'فهم معاني الآيات يساعد على تثبيت الحفظ ويزيد من تدبر الطالب، كما توصي بذلك مناهج التحفيظ الحديثة.',
        createdAt: now,
        ageRange: '10+',
        studentTip: 'اقرأ تفسير الآيات قبل الحفظ، وحاول شرحها لنفسك أو لغيرك.',
        sheikhTip:
            'اشرح معاني الكلمات الصعبة، واطرح أسئلة تحفز التفكير والتدبر.',
      ),
      Tip(
        id: 6,
        title: 'التكرار بصوت مسموع',
        content:
            'التكرار بصوت مرتفع ينشط أكثر من حاسة في الدماغ ويزيد من سرعة الحفظ، حسب دراسات علم النفس التربوي.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip:
            'كرر الآيات بصوت مسموع عدة مرات، واطلب من أحد أفراد أسرتك الاستماع لك.',
        sheikhTip: 'اطلب من الطالب التسميع بصوت واضح، وصحح له الأخطاء فورًا.',
      ),
      Tip(
        id: 7,
        title: 'استخدام الكتابة لتثبيت الحفظ',
        content:
            'كتابة الآيات بخط اليد تساعد على ترسيخها في الذاكرة الحركية، كما أثبتت دراسات التعلم النشط.',
        createdAt: now,
        ageRange: '12+',
        studentTip:
            'اكتب الآيات التي تحفظها في دفتر خاص، ولو مرة واحدة أسبوعيًا.',
        sheikhTip: 'شجع الطلاب الأكبر سنًا على كتابة الآيات كواجب منزلي.',
      ),
      Tip(
        id: 8,
        title: 'تثبيت الحفظ بالمراجعة الجماعية',
        content:
            'المراجعة مع الزملاء أو الأسرة تزيد من الحافز وتقلل من رهبة التسميع، حسب خبراء التربية.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip:
            'راجع مع صديق أو أحد أفراد الأسرة، واطلب منهم تصحيح أخطائك.',
        sheikhTip: 'نظم مسابقات مراجعة جماعية أو حلقات تسميع بين الطلاب.',
      ),
      Tip(
        id: 9,
        title: 'تحديد هدف واضح وجدول زمني',
        content:
            'وجود هدف محدد وجدول زمني للحفظ يزيد من الإنجاز ويقلل من التسويف، كما توصي بذلك الدراسات الحديثة.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip:
            'حدد لنفسك هدفًا شهريًا (مثلاً: حفظ سورة البقرة خلال شهرين).',
        sheikhTip:
            'ساعد كل طالب في وضع خطة حفظ واقعية ومكتوبة، وتابع تقدمه أسبوعيًا.',
      ),
      Tip(
        id: 10,
        title: 'الراحة والنوم الكافي',
        content:
            'النوم الجيد والراحة الذهنية ضروريان لتثبيت المعلومات الجديدة، حسب أبحاث علم الأعصاب.',
        createdAt: now,
        ageRange: 'جميع الأعمار',
        studentTip: 'نم جيدًا قبل جلسة الحفظ، ولا تحفظ وأنت متعب أو جائع.',
        sheikhTip:
            'انصح الطلاب بعدم السهر ليلة الحفظ، وذكرهم بأهمية الراحة للجسم والعقل.',
      ),
    ];
    for (final tip in defaultTips) {
      await tipsBox.put(tip.id, tip);
    }
  }
  await Hive.openBox<AppSettings>('settings');
  await app.main();
}
