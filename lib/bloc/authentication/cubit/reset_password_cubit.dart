import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/View/authentication/login_page.dart';
import 'package:flutter_application_4/View/authentication/otp.dart';
import 'package:flutter_application_4/View/authentication/reset_password.dart';
import 'package:flutter_application_4/View/educational_content/language/select_language.dart';


import 'package:flutter_application_4/View/profile/settings/settings.dart';


import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class ResetPasswordCubit extends Cubit<AuthState> {
  ResetPasswordCubit() : super(AuthInitial());

  Future<void> verifyEmail(String email, BuildContext context) async {
    emit(AuthLoading());

    try {
      final response = await http.post(
        Uri.parse("${URL}Ath/Otp.php?m=1"),
        body: {
          'email': email,
        },
      );

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        emit(AuthSuccess(responseBody['message']));
        // ignore: use_build_context_synchronously
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => OtpScreen(
                      email: email,
                      stet: true,
                      image: "",
                      name: "",
                      password: "",
                    )));
      } else {
         ScaffoldMessenger.of(context).showSnackBar( SnackBar(
        content: Text("$responseBody['message']"),
        backgroundColor: Colors.red,
      ));
        emit(AuthError(responseBody['message']));
      }
    } catch (e) {
      emit(AuthError('Failed to login.'));
    }
  }

// ignore: non_constant_identifier_names
  Future<void> VerifyCode(String email, String verification_code, bool stat,
      BuildContext context) async {
    emit(AuthLoading());
    try {
      final response = await http.post(
        Uri.parse('${URL}Ath/Otp.php?m=2'),
        body: {
          'email': email,
          'verification_code': verification_code,
        },
      );
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        emit(AuthSuccess(responseBody['message']));
        if (stat == false) {
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const Selection()));
        } else {
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => NewPassword(
                        email: email,
                        isLogin: false,
                      )));
        }
      } else {
        emit(AuthError(responseBody['message']));
      }
    } catch (e) {
      emit(AuthError('Failed to login.'));
    }
  }

// ignore: non_constant_identifier_names
  Future<void> ChangePassword(
      String email, String password, bool isOute, BuildContext context) async {
    emit(AuthLoading());
    try {
      final response = await http.post(
        Uri.parse('${URL}Ath/Rest_passord.php'),
        body: {
          'email': email,
          'password': password,
        },
      );
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        emit(AuthSuccess(responseBody['message']));
        isOute == true
            // ignore: use_build_context_synchronously
            ? Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => Login()))
            // ignore: use_build_context_synchronously
            : Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => const Settings()));
      } else {
        emit(AuthError(responseBody['message']));
      }
    } catch (e) {
      emit(AuthError('Failed to login.'));
    }
  }
}
