import 'package:flutter/material.dart';

class AboutApp extends StatelessWidget {
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.close,
              color: Colors.blue,
            ),
          ),
          title: const Text(
            "من نحن",
            style: TextStyle(
              fontFamily: 'Lyon Arabic Display',
              color: Colors.blue,
              fontSize: 18,
            ),
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
        ),
        body: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          padding: EdgeInsets.all(7),
          child: ListView(
            children: [
              Container(
                height: 0.2,
                color: isDarkMode
                    ? const Color.fromARGB(78, 255, 255, 255)
                    : const Color.fromARGB(80, 33, 149, 243),
              ),
             const SizedBox(
                height: 10,
              ),
              const Text(
                '''كن خبيرًا في فهم اللغات البرمجية من خلال تطبيق التعلم التفاعلي الخاص بنا!
سواء كنت مبتدئًا أو تتطلع إلى صقل مهاراتك، فإن تطبيقنا يوفر طريقة ديناميكية لإتقان هذه التقنيات القوية.
    ''',
                style: TextStyle(
                  fontSize: 16.5, 
                  height: 1.5,
                  fontWeight: FontWeight.w500
                  ),
              ),
              
              const Align(
                alignment: Alignment.centerRight,
                child: Text("سمات :",style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue,
                  ),)
                ),
                
                const Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Text('''
                    
• اللغات البرمجية : اختبر اللغة البرمجيةالتي تود تعلمها وأنطلق معنا نحو فهم أفضل.
                    
• الأساليب المتنوعة: أختر الأسلوب الذي يناسبك لفهم الدرس سواء كان فيديو أو نص.
                    
 • الاختبارات: اختبر معلوماتك عبر مختلف الفئات والمستويات.
                    
• أستعن بذكاء الاصطناعي: في حال مواجهة أي نقطة صعبة في الدرس بإمكانك طلب توضيحها عبر الذكاء الاصطناعي الخلص بنا.
                    
 • المتصدرين: التنافس مع الآخرين وتتبع التقدم المحرز الخاص بك.
                    
• الدردشة الفورية: قم بمشاركة الأفكار والمشكلات في الدردشةالموجودة في تطبيقنا.
                    
• محرر الأكود: قم بتحرير الأكواد الخاصة بك وتنفيذها عبر محرر الأكواد الخاص بنا.
                    
تدرب الآن وابدأ في إنشاء تطبيقات مذهلة باستخدام اللغات البرمجية.''',
                     
                     style: TextStyle(fontSize: 16,)),
                )
            ],
          ),
        ),
      ),
    );
  }
}
