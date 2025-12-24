import 'package:flutter/material.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/reset_password_cubit.dart';


import 'package:flutter_application_4/widget/Imag_Loogin.dart';
import 'package:flutter_application_4/widget/TextFiald.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RestPassord extends StatelessWidget {
  final bool? stet;
  RestPassord({super.key, this.stet});
  final TextEditingController emailController = TextEditingController();
       void verification(
      BuildContext context,
      TextEditingController emailController,) {
    if (emailController.text != "") {
      BlocProvider.of<ResetPasswordCubit>(context)
       .verifyEmail(emailController.text, context);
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
          child: ListView(
            children: [
              const ImagLogin(
                height: 250,
              ),
              Container(
              decoration: BoxDecoration(
                  color:Theme.of(context).scaffoldBackgroundColor,
                  borderRadius:const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15))),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      "إعادة تعيين كلمة المرور",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 30),
                    Text(
                      "يرجى إدخال عنوان بريدك الإلكتروني المرتبط بحسابك سنرسل إليك رمزًا لإعادة تعيين كلمة المرور.",
                      textAlign: TextAlign.center,
                      style:Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 40),
                    TextField_CodeTime(
                      Controller: emailController,
                      label_text: 'البريد الإلكتروني',
                      isenabled: true,
                    ),
                    const SizedBox(height: 40),
                    ButtonCodeTime(
                        functiona: () {
                          verification(context,emailController,);
                        },
                        title: 'التحقق',
                        height: 55,
                        width: 350,
                      ),
                    const SizedBox(height: 211),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      )
    )
  );
 }
}