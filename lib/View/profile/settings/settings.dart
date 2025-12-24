import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/about/halpe.dart';
import 'package:flutter_application_4/View/about/method_of_use.dart';
import 'package:flutter_application_4/View/authentication/reset_password.dart';
import 'package:flutter_application_4/View/welcoming_page/my_home_page.dart';

import 'package:flutter_application_4/View/profile/settings/setting_widget.dart';
import 'package:flutter_application_4/View/profile/settings/show_bottom_sheet.dart';
import 'package:flutter_application_4/View/welcoming_page/onbboarding.dart';
import 'package:flutter_application_4/main.dart';
import 'package:share/share.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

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
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => MyHomePage()));
            },
            icon: const Icon(
              Icons.arrow_back_sharp,
              color: Colors.blue,
            ),
          ),
          title: const Text(
            "الإعدادات",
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
          child: ListView(
            children: [
              Container(
                height: 0.2,
                color: isDarkMode
                    ? const Color.fromARGB(78, 255, 255, 255)
                    : const Color.fromARGB(80, 33, 149, 243),
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.only(top: 5),
                    width: MediaQuery.of(context).size.width * 0.95,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                alignment: FractionalOffset.bottomRight,
                                child: Text(
                                  " الحساب",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Container(
                                height: 165,
                                width: MediaQuery.of(context).size.width * 0.99,
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5))),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      child: rowSetting(
                                          "أنطلق إلى النسخة المدفوعة",
                                          Icons.golf_course,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                          content: Text(
                                              'النسخة الآن في المرحلة التجريبية!'),
                                          backgroundColor: Colors.red,
                                        ));
                                      },
                                    ),
                                    LinSpese(isDarkMode: isDarkMode),
                                    InkWell(
                                      child: rowSetting(
                                          "تغيير كلمة المرور",
                                          Icons.password_sharp,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    NewPassword(
                                                      email:
                                                          boxData!.get("email"),
                                                      isLogin: false,
                                                    )));
                                      },
                                    ),
                                    LinSpese(isDarkMode: isDarkMode),
                                    InkWell(
                                      child: rowSetting(
                                          "تغيير اللغة البرمجية",
                                          Icons.code,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        customShowBottomSheet(context, true);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Container(
                                alignment: FractionalOffset.bottomRight,
                                child: Text(
                                  " مشاركة",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Container(
                                height: 110,
                                width: MediaQuery.of(context).size.width * 0.99,
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5))),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      child: rowSetting(
                                          "تقييم التطبيق",
                                          Icons.star_border_purple500_sharp,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                          content: Text(
                                              'النسخة الآن في المرحلة التجريبية!'),
                                          backgroundColor: Colors.red,
                                        ));
                                      },
                                    ),
                                    LinSpese(isDarkMode: isDarkMode),
                                    InkWell(
                                      child: rowSetting(
                                          "دعوة الأصدقاء",
                                          Icons.perm_contact_cal_outlined,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        Share.share(
                                            'https://www.programiz.com/python-programming/online-compiler/');
                                      },
                                    ),
                                    
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Container(
                                alignment: FractionalOffset.bottomRight,
                                child: Text(
                                  "مساعدة",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Container(
                                height: 110,
                                width: MediaQuery.of(context).size.width * 0.99,
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5))),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      child: rowSetting(
                                          "طريقة الإستخدام",
                                          Icons.account_box_rounded,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    UsageInstructionsPage()));
                                        //
                                      },
                                    ),
                                    LinSpese(isDarkMode: isDarkMode),
                                    InkWell(
                                      child: rowSetting(
                                          "من نحن ؟",
                                          Icons.star_border_purple500_sharp,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const AboutApp()));
                                        //  Share.share('https://www.programiz.com/python-programming/online-compiler/');
                                      },
                                    ),
                                    // Container(color: Colors.white,height: 1,),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Container(
                                alignment: FractionalOffset.bottomRight,
                                child: Text(
                                  " لا تقرب هذه المنطقة",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Container(
                                height: 110,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5))),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      child: rowSetting(
                                          "Log Out",
                                          Icons.logout_rounded,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        boxData!.put("userId_tmp", boxData!.get("userId"));
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  OnboardingScreen()),
                                        );

                                        boxData!.delete("IsLogin");
                                        
                                      },
                                    ),
                                    LinSpese(isDarkMode: isDarkMode),
                                    InkWell(
                                      child: rowSetting(
                                          "Delete Account",
                                          Icons.delete_sweep,
                                          isDarkMode ? true : false),
                                      onTap: () {
                                        boxData?.delete("email");
                                        //  Share.share('https://www.programiz.com/python-programming/online-compiler/');
                                      },
                                    ),
                                    // Container(color: Colors.white,height: 1,),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 40,
                              ),
                              const Text(
                                "Version 1.0",
                                style: TextStyle(fontSize: 14),
                              ),
                              const Text(
                                "2025@ CodeTime",
                                style: TextStyle(fontSize: 14),
                              ),
                              const SizedBox(
                                height: 40,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
