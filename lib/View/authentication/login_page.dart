import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/authentication/check_email.dart';
import 'package:flutter_application_4/View/authentication/register_page.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/login_cubit.dart';
import 'package:flutter_application_4/widget/Imag_Loogin.dart';
import 'package:flutter_application_4/widget/TextFiald.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Login({super.key});
  void verification(BuildContext context, TextEditingController emailController,
      TextEditingController passwordController) {
    if (emailController.text != "" && passwordController.text != "") {
      BlocProvider.of<LoginCubit>(context)
          .login(emailController.text, passwordController.text, context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('يرجى ملأ الحقول الفارغة'),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          color: const Color.fromRGBO(49, 127, 212, 1),
          child: Column(
            verticalDirection: VerticalDirection.down,
            children: [
              const SizedBox(
                height: 32,
              ),
              const ImagLogin(height: 250),
              Expanded(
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
                        const SizedBox(height: 15),
                        Text(
                          "تسجيل  الدخول",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 40),
                        TextField_CodeTime(
                          Controller: emailController,
                          label_text: 'البريد الإلكتروني',
                          isenabled: true,
                        ),
                        const SizedBox(height: 30),
                        TextField_CodeTime(
                          Controller: passwordController,
                          label_text: 'كلمة المرور',
                          isenabled: true,
                        ),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RestPassord(),
                                  ),
                                );
                              },
                              child: Text(
                                "نسيت كلمة المرور ؟",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        ButtonCodeTime(
                        functiona: () {
                          verification(context, emailController,
                              passwordController);
                        },title: 'تسجيل الدخول',
                        height: 55,
                        width: 350,
                      ),
                        const SizedBox(height: 34),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Register()
                                )
                             );
                          },
                          child: Text('لا تمتلك حساب ؟ أنشاء حساب جديد',
                              style: Theme.of(context).textTheme.bodyLarge),
                        ),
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