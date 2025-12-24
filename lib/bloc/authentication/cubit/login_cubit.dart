import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/View/educational_content/language/select_language.dart';
import 'package:flutter_application_4/View/welcoming_page/my_home_page.dart';
import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class LoginCubit extends Cubit<AuthState> {
  LoginCubit() : super(AuthInitial());

  Future<void> login(
      String email, String password, BuildContext context) async {
    emit(AuthLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}Ath/login.php?m=4"),
        body: {
          'email': email,
          'password': password,
        },
      );
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        final int userId = responseBody['user_id'];
        emit(AuthSuccess(responseBody['message']));
        boxData?.put('IsLogin', "true");
        

        // عرض نافذة التنبيه بعد تسجيل الدخول بنجاح
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('تم التسجيل بنجاح'),
          backgroundColor: Colors.green,
        ));
        if (boxData!.get("userId_tmp") == userId) {
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MyHomePage()),
          );
        } else {
          boxData?.put('userId', userId);
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Selection()),
          );
        }
      } else {
        emit(AuthError(responseBody['message']));
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('هناك مشكلة في عملية التسجيل! تأكد من معلومات التسجيل'),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      emit(AuthError('Failed to login.'));
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('هناك مشكلة في الاتصال بالسيرفر'),
        backgroundColor: Colors.red,
      ));
    }
  }
}
