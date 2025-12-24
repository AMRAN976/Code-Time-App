import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/View/authentication/otp.dart';
import 'package:flutter_application_4/View/educational_content/language/select_language.dart';


import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class RegisterCubit extends Cubit<AuthState> {
  RegisterCubit() : super(AuthInitial());
  Future<void> register(String name, String email, String password,
      String image, BuildContext context) async {
    final navigator = Navigator.of(context);
    emit(AuthLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}Ath/Otp.php?m=4"),
        body: {
          'email': email,
        },
      );

      final responseBody = json.decode(response.body);

      if (responseBody['status'] == 'success') {
        emit(AuthSuccess(responseBody['message']));

        navigator.pushReplacement(
          MaterialPageRoute(
            builder: (context) => OtpScreen(
              email: email,
              name: name,
              password: password,
              image: image,
              stet: false,
            ),
          ),
        );
      } else {
        emit(AuthError(responseBody['message']));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('هناك مشكلة في عملية التسجيل! '),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      emit(AuthError('Failed to register.'));
    }
  }


  Future<void> otpAuthRegistration(String name, String email, String password,
      String image, String verificationCode, BuildContext context) async {
    final navigator = Navigator.of(context);
    emit(AuthLoading());

    try {
      print("Sending request...");
      final response = await http.post(
        Uri.parse("${URL}Ath/Otp.php?m=3"),
        body: {
          'email': email,
          'verification_code': verificationCode,
          'name': name,
          'password': password,
          'Image': image
        },
      );

      print("Received response: ${response.body}");
      final responseBody = json.decode(response.body);

      if (responseBody['status'] == 'success') {
        final int userId = responseBody['user_id']; // استخراج معرف المستخدم
        emit(AuthSuccess(responseBody['message']));
        boxData?.put('email', email);
        boxData?.put('name', name);
        boxData?.put('IsLogin', "true");
        boxData?.put('userId', userId); // حفظ معرف المستخدم في الصندوق
        navigator.pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Selection(),
          ),
        );
      } else {
        emit(AuthError(responseBody['message']));
      }
    } catch (e) {
      print("Error: $e");
      emit(AuthError('Failed to loginbb.'));
    }
  }
}
