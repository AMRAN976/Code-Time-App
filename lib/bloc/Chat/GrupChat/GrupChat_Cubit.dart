
import 'dart:async';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Chat/GrupChat/GrupChat_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Cubit Class
class GrupChatLoadedCubit extends Cubit<GrupChatState> {
 
  StreamSubscription? _subscription;

  GrupChatLoadedCubit() : super(GrupChatLoadingaa());

  // دالة لجلب البيانات من الـ API
  // ignore: non_constant_identifier_names
  Future<void> GrupView(String UserId) async {
   
    try {
      
      final response = await http.post(
        Uri.parse(URL+"chat/group_data.php"),
      
       
        body: {
          'user_id': UserId.toString(),
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Data loaded successfully: $data');

        // تمرير البيانات إلى الحالة DataLoaded مع الفصل بين الاستعلامين
        emit(GrupChatLoaded(data));
      } else {
        print('Failed to get data with status code: ${response.statusCode}');
        emit(DataError('Failed to GetData.'));
      }
    } catch (e) {
      print('Failed to connect: $e');
      emit(DataError('Failed to connect.'));
    }
  }

  // ignore: non_constant_identifier_names
  void startAutoRefresh(String UserId) {
    _subscription?.cancel(); // تأكد من عدم وجود Stream سابق
    _subscription = Stream.periodic(const Duration(seconds: 10)).asyncMap((_) => GrupView(UserId)).listen((_) {});
  }

  // إيقاف التحديث التلقائي
  void stopAutoRefresh() {
    _subscription?.cancel();
  }

  @override
  Future<void> close() {
    stopAutoRefresh(); // إيقاف التحديث عند إغلاق Cubit
    return super.close();
  }
}