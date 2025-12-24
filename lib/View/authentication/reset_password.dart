
import 'package:flutter/material.dart';

import 'package:flutter_application_4/bloc/authentication/cubit/reset_password_cubit.dart';
// import 'package:flutter_application_4/bloc/authentication/login_cubit.dart';
// import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_application_4/widget/Imag_Loogin.dart';
import 'package:flutter_application_4/widget/TextFiald.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: use_key_in_widget_constructors
class NewPassword extends StatelessWidget {
  final String? email;
  final bool isLogin;
  NewPassword({super.key, this.email, required this.isLogin});
  
  final TextEditingController newpasswordController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void verification(
    BuildContext context,
    TextEditingController passwordController,
    TextEditingController newpasswordController,
    TextEditingController emailController
  ) async {
    bool isOute = isLogin ? false : true;
    String? emailSend = isLogin ? emailController.text : email;
    if (passwordController.text == "" && newpasswordController.text == "") {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('يرجى ملأ الحقول الفارغة'),
        backgroundColor: Colors.red,
      ));
    } else {
      if (passwordController.text == newpasswordController.text) {
        BlocProvider.of<ResetPasswordCubit>(context)
            .ChangePassword("$emailSend", passwordController.text, isOute, context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('الحقول المدخلة غير متطابقة'),
          backgroundColor: Colors.red,
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          color: const Color.fromRGBO(49, 127, 212, 1),
          child: Column(  // استخدم Column هنا
            children: [
              const ImagLogin(height: 250),
              Expanded(
                flex: 6,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: ListView(
                      children: [
                        const SizedBox(height: 40),
                        Text(
                          "إعادة تعيين كلمة المرور",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        isLogin ? const SizedBox(height: 50) : const SizedBox(height: 30),
                        isLogin
                            ? TextField_CodeTime(
                                Controller: emailController,
                                label_text: 'البريد الإلكتروني',
                                isenabled: true,
                              )
                            : Container(),
                        const SizedBox(height: 30),
                        TextField_CodeTime(
                          Controller: passwordController,
                          label_text: 'كلمة المرور الجديدة',
                          isenabled: true,
                        ),
                        const SizedBox(height: 30),
                        TextField_CodeTime(
                          Controller: newpasswordController,
                          label_text: 'تأكيد كلمة المرور',
                          isenabled: true,
                        ),
                        const SizedBox(height: 80),
                        ButtonCodeTime(
                          functiona: () {
                            verification(context, passwordController, newpasswordController, emailController);
                          },
                          title: 'إعادة التعيين',
                          height: 55,
                          width: 350,
                        ),
                        isLogin ? const SizedBox(height: 40) : const SizedBox(height: 148),
                        
                        
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}