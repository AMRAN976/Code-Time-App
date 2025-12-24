import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/View/authentication/login_page.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/register_cubit.dart';

import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/Imag_Loogin.dart';
import 'package:flutter_application_4/widget/TextFiald.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Register extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Register({super.key});

  void verification(
      BuildContext context,
      TextEditingController nameController,
      TextEditingController emailController,
      TextEditingController passwordController) async {
    var initialImage = await rootBundle.load("assets/imiges/personalities/person1.jpg");
    Uint8List initialImageUint = initialImage.buffer.asUint8List();
    String imge = base64.encode(initialImageUint);
    boxData?.put('Image', imge);
    if (nameController.text != "" &&
        emailController.text != "" &&
        passwordController.text != "") {
      // ignore: use_build_context_synchronously
      BlocProvider.of<RegisterCubit>(context).register(
          nameController.text,
          emailController.text,
          passwordController.text,
          boxData!.get("Image"),
          context);
    } else {
      // ignore: use_build_context_synchronously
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
          child: ListView(
            children: [
              const ImagLogin(height: 250),
              Container(
                height: MediaQuery.of(context).size.width + 200,
                decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15))),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),
                      Text(
                        "حساب جديد",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 45),
                      TextField_CodeTime(
                        Controller: nameController,
                        label_text: 'الأسم',
                        isenabled: true,
                      ),
                      const SizedBox(height: 30),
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
                      const SizedBox(height: 50),
                      ButtonCodeTime(
                        functiona: () {
                          verification(context, nameController, emailController,
                              passwordController);
                        },
                        title: 'التسجيل',
                        height: 55,
                        width: 350,
                      ),
                      const SizedBox(height: 30),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(context,
                              MaterialPageRoute(builder: (context) => Login()));
                        },
                        child: Text(
                          'هل تملك حساب ؟ سجل دخولك',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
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
