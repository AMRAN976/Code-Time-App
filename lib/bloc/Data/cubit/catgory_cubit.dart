import 'dart:convert';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
class CatgoryCubit extends Cubit<DataState> {
  CatgoryCubit() : super(DataInitial());
  Future<void> dataCatgorys(String userId, String languageId) async {
    emit(DataLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}date/categories_data.php"),
        body: {
          'LanguageID': languageId,
          'user_id': userId,
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // استخراج البيانات لكل استعلام
        final query1Data = data['a']; 
        final query2Data = data['n']; 
        final query3Data = data['r'];
        final query4Data = data['User_data'];
        // تمرير البيانات إلى الحالة DataLoaded مع الفصل بين الاستعلامين
        emit(DataLoadedhome(query1Data, query2Data,query3Data,query4Data));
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