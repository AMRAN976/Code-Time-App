import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class LessonCubit extends Cubit<DataState> {
  LessonCubit() : super(DataInitial());

  Future<void> dataLecther(String categoriesID, int userId,) async {
    emit(DataLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}date/lessons_data.php?m=1"),
        body: {
          'CategoriesID': categoriesID,
          'user_id': userId.toString(),
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        emit(DataLoaded(data));
       
      } else {
        emit(DataError('Failed to GetData.'));
      }
    } catch (e) {
      emit(DataError('Failed to connect.'));
    }
  }

  Future<void> changeStateLessonID(
    String userId,
    String languageId,
    String lessonId,
    int degree,
    String lessonIdNext,
    String categroyId,
     BuildContext context
  ) async {
    emit(DataLoading());
    try {
      final response = await http.post(
        Uri.parse('${URL}date/lessons_data.php?m=2'),
        body: {
          'user_id': userId,
          'Categroy_id': categroyId,
          'LanguageID': languageId,
          'lesson_id': lessonId,
          'Degree': degree.toString(),
          'LessonIdNext': lessonIdNext,
          
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        emit(DataLoaded(data));
  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('هناك مشكلة في عملية التسجيل! تأكد من معلومات التسجيل'),
        backgroundColor: Colors.red,
      ));
      } else {
        emit(DataError('Failed to GetData.'));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('هناك مشكلة في عملية التسجيل! تأكد من معلومات التسجيل'),
        backgroundColor: Colors.red,
      ));
      }
    } catch (e) {
      emit(DataError('Failed to connect.'));
    }
  }
}

