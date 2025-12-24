// import 'dart:js';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/Server/api_service.dart';
// import 'package:flutter_application_4/View/authentication/login_page.dart';
// import 'package:flutter_application_4/View/authentication/otp.dart';
// import 'package:flutter_application_4/View/authentication/reset_password.dart';
// import 'package:flutter_application_4/View/educational_content/language/select_language.dart';
// import 'package:flutter_application_4/View/my_home_page.dart';
// import 'package:flutter_application_4/View/new_passord.dart';
// import 'package:flutter_application_4/View/otp.dart';
// import 'package:flutter_application_4/View/profile/settings/settings.dart';


// import 'package:flutter_application_4/View/Register.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_4/View/RestPassord.dart';
import 'package:flutter_application_4/bloc/authentication/login_stat.dart';
import 'package:flutter_application_4/main.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditAcontCubit extends Cubit<AuthState> {
  EditAcontCubit() : super(AuthInitial());

  
  Future<void> editAcont(
      String name, String email, String image, BuildContext context) async {
    emit(AuthLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}Ath/login.php?m=2"),
        body: {
          'name': name,
          'email': email,
          'image': image,
        },
      );
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        emit(AuthSuccess(responseBody['message']));
        boxData?.put('Image', image);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('تم تعديل المعلومات بنجاح'),
        backgroundColor: Color.fromARGB(255, 54, 244, 86),
      ));
      } else {
        emit(AuthError(responseBody['message']));
      }
    } catch (e) {
      emit(AuthError('Failed to register.'));
    }
  }

  //  Future<void> deletAcont(
      // String name, String email, String image, BuildContext context) async {
    // emit(AuthLoading());
    // try {
      // final response = await http.post(
        // Uri.parse("${URL}Ath/login.php?m=2"),
        // body: {
          // 'name': name,
          // 'email': email,
          // 'image': image,
        // },
      // );
      // final responseBody = json.decode(response.body);
      // if (responseBody['status'] == 'success') {
        // emit(AuthSuccess(responseBody['message']));
        // boxData?.put('Image', image);
        // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        // content: Text('تم تعديل المعلومات بنجاح'),
        // backgroundColor: Color.fromARGB(255, 54, 244, 86),
      // ));
      // } else {
        // emit(AuthError(responseBody['message']));
      // }
    // } catch (e) {
      // emit(AuthError('Failed to register.'));
    // }
  // }
}
