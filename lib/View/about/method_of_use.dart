import 'package:flutter/material.dart';

class UsageInstructionsPage extends StatelessWidget {
  final List<Map<String, String>> steps = [
    {
      'title':
          'مرحباً بك في تطبيق تعلم لغات البرمجة! إليك كيفية استخدام التطبيق لتحقيق أقصى استفادة من تجربة التعلم:',
      'description': '',
    },
    {
      'title': '1. تسجيل حساب جديد',
      'description': 'للبدء، قم بإنشاء حساب جديد باتباع الخطوات التالية:\n'
          '- اضغط على زر "تسجيل حساب".\n'
          '- أدخل بياناتك الأساسية مثل الاسم، البريد الإلكتروني، وكلمة المرور.\n'
          '- اضغط على زر "تسجيل" لإكمال عملية التسجيل.',
    },
    {
      'title': '2. اختيار لغة البرمجة',
      'description':
          'بعد تسجيل الدخول، اختر لغة البرمجة التي ترغب في تعلمها. ستجد قائمة باللغات المتاحة مثل Python، JavaScript، C++ وغيرها. اختر اللغة المناسبة لك.',
    },
    {
      'title': '3. الصفحة الرئيسية',
      'description':
          'بمجرد اختيار اللغة، ستنتقل إلى الصفحة الرئيسية التي تحتوي على أقسام مختلفة. كل قسم يعرض مواضيع متنوعة متعلقة باللغة المختارة.',
    },
    {
      'title': '4. استعراض الأقسام والدروس',
      'description': 'في كل قسم، ستجد مجموعة من الدروس. كل درس يحتوي على:\n'
          '- محتوى مرئي: فيديوهات تعليمية تشرح المفاهيم والأدوات.\n'
          '- محتوى نصي: مقالات ونصوص تكميلية تعزز الفهم.\n'
          '- أسئلة: اختبارات قصيرة للتأكد من استيعاب المحتوى.\n'
          '- مساعد ذكي: روبوت دردشة يمكنه مساعدتك في الإجابة على استفساراتك.',
    },
    {
      'title': '5. استعراض النتائج',
      'description':
          'بعد إكمال الدروس والاختبارات، يمكنك استعراض نتائجك ومعرفة مدى تقدمك. ستظهر لك درجاتك ونقاط القوة والضعف.',
    },
    {
      'title': '6. صفحة عرض المتقدمين',
      'description':
          'يمكنك الاطلاع على قائمة المتعلمين الآخرين في التطبيق ومعرفة إنجازاتهم ومشاركتهم في الدروس والمسابقات.',
    },
    {
      'title': '7. صفحة الدردشة',
      'description':
          'شارك في المحادثات والنقاشات مع المتعلمين الآخرين في صفحة الدردشة. يمكنك تبادل الأفكار والاستفسارات والملاحظات.',
    },
    {
      'title': '8. صفحة الإحصائيات',
      'description':
          'اعرض إحصائيات تقدمك في تعلم اللغة. ستجد رسوم بيانية ونسب تعكس مدى تقدمك وتحسنك في اللغة البرمجية التي اخترتها.',
    },
    {
      'title': '9. محررات الأكواد',
      'description':
          'التطبيق يحتوي على محررات أكواد مدمجة لتتمكن من كتابة وتشغيل الأكواد مباشرة داخل التطبيق. جرّب الأكواد واحصل على تغذية راجعة فورية.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
           title: const Text(
            'طريقة الاستخدام',
            style: TextStyle(
              fontFamily: 'Lyon Arabic Display',
              color: Colors.blue,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
          titleTextStyle: Theme.of(context).appBarTheme.titleTextStyle,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.close,
              color: Colors.blue,
            ),
          ),
        ),
        body: Column(
          children: [
             Container(
                height: 0.2,
                color: isDarkMode
                    ? const Color.fromARGB(78, 255, 255, 255)
                    : const Color.fromARGB(80, 33, 149, 243),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: ListView.builder(
                  itemCount: steps.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            
                            Text(
                              steps[index]['title']!,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight:index==0? FontWeight.w700:FontWeight.w500,
                              ),
                            ),
                           steps[index]['description']!=""? const SizedBox(height: 8.0):Container(),
                            steps[index]['description']!=""?Text(
                              steps[index]['description']!,
                              style:const TextStyle(fontSize: 16),
                            ):const SizedBox(height: 1,),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
