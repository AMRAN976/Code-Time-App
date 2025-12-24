import 'dart:convert';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class LanguageCubit extends Cubit<DataState> {
  LanguageCubit() : super(DataInitial());
    Future<void> selectionLanguage() async {
    emit(DataLoading());
    try {
      final response = await http.get(
        Uri.parse("${URL}date/language_data.php"),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        emit(DataLoaded(data));
      } else {
        emit(DataError('Failed to fetch data: ${response.statusCode}'));
      }
    } catch (e) {
      emit(DataError('Failed to fetch data'));
    }
  }


  Future<void> viewDateProfile(String user) async {
    emit(DataLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}profile/Profile_data.php"),
        body: {
          'user_id': user,
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // print('Data loaded successfully: $data');

        final query1Data = data['languages'];

        final query2Data = data['ranked_users'];
        final query3Data = data['DegreeSum'];
        emit(DataLoaded2(query1Data, query2Data, query3Data));
      } else {
        // print('Failed to get data with status code: ${response.statusCode}');
        emit(DataError('Failed to GetData.'));
      }
    } catch (e) {
      // print('Failed to connect: $e');
      emit(DataError('Failed to connect.'));
    }
  }
}