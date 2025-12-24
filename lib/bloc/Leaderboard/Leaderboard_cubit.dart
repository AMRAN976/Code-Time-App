import 'dart:async';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Leaderboard/Leaderboard_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Cubit Class
class LeaderboardCubit extends Cubit<LeaderboardState> {
  StreamSubscription? _subscription;

  LeaderboardCubit() : super(LeaderboardLoadingaa());

  get m => null;

  Future<void> leaderboard(String languageID) async {
    try {
      final response = await http.post(
        Uri.parse("${URL}leaderboard/leaderboard_data.php"),
        body: {
          'LanguageID': languageID,
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Data loaded successfully: $data');

        // استخراج البيانات لكل استعلام
        final query1Data =
            data['level_of_progress_All']; // بيانات الاستعلام الأول
        final query2Data =
            data['level_of_progress_languge']; // بيانات الاستعلام الثاني

        emit(LeaderboardLoaded(query1Data, query2Data));
      } else {
        print('Failed to get data with status code: ${response.statusCode}');
        emit(DataError('Failed to GetData.'));
      }
    } catch (e) {
      print('Failed to connect: $e');
      emit(DataError('Failed to connect.'));
    }
  }

  // بدء التحديث التلقائي باستخدام Stream
  void startAutoRefresh(String languageID) {
    _subscription?.cancel(); // تأكد من عدم وجود Stream سابق
    _subscription = Stream.periodic(const Duration(seconds: 10))
        .asyncMap((_) => leaderboard(languageID))
        .listen((_) {});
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
