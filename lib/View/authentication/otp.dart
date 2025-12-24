import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';
import 'package:flutter_application_4/View/authentication/check_email.dart';
import 'package:flutter_application_4/View/authentication/register_page.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/register_cubit.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/reset_password_cubit.dart';


// import 'package:flutter_application_4/bloc/authentication/login_cubit.dart';
// import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_application_4/widget/Imag_Loogin.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  final String name;
  final String password;
  final String image;
  final bool stet;
  OtpScreen(
      {super.key,required this.email,required this.stet,
      required this.name,required this.password,required this.image});

  final List<TextEditingController> _controllers =
      List.generate(5, (index) => TextEditingController());

  void _collectOtp(BuildContext context) {
    print(stet);
    String otp = _controllers.map((controller) => controller.text).join();
    if (otp.length == 5) {
      if(stet==false){
          BlocProvider.of<RegisterCubit>(context)
    .otpAuthRegistration(name,email,password,image,otp,context);
    
      }else{
        BlocProvider.of<ResetPasswordCubit>(context)
          .VerifyCode(email, otp, stet, context);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إدخال رمز التحقق بالكامل'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
        body: Container(
          color: const Color.fromRGBO(49, 127, 212, 1),
          child: ListView(
            children: [
              const ImagLogin(height: 250),
              Container(
                decoration:  BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius:const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),
                       Text(
                        "التحقق من الإيميل",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 40),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          "لقد أرسلنا رمز تحقق مكونًا من 6 أرقام إلى عنوان بريدك الإلكتروني: $email  يرجى إدخال الرمز أدناه لإكمال العملية.",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            width: 57,
                            height: 65,
                            color: const Color.fromARGB(101, 228, 226, 226),
                            child: TextField(
                              controller: _controllers[index],
                              maxLength: 1,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                counterText: "", // إخفاء عداد الأحرف
                                border: InputBorder.none,
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(2),
                                  borderSide: const BorderSide(
                                      color: Colors.blue, width: 2),
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isNotEmpty && index < 5) {
                                  FocusScope.of(context).nextFocus();
                                } else if (value.isEmpty && index > 0) {
                                  FocusScope.of(context).previousFocus();
                                }
                              },
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 60),
                      ButtonCodeTime(
                        functiona:  () => _collectOtp(context),
                        title: 'تأكيد',
                        height: 55,
                        width: 350,
                      ),
                      const SizedBox(height: 80),
                      TextButton(
                        onPressed: () {
                         stet==false? Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Register(),
                            ),
                          ):Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RestPassord(),
                            ),
                          );
                        },
                        child: Text(
                          'الإيميل خاطئ، إعادة الكتابة',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
              
            ],
          ),
        ),
    );
  }
}
