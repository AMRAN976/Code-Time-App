 import 'package:intl/intl.dart';

  String extractTime(String dateTimeString) {
    // تحليل سلسلة التاريخ والوقت باستخدام مكتبة intl
    DateTime dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTimeString);

    // استخراج الوقت فقط بتنسيق hh:mm a لصيغة 12 ساعة مع AM/PM
    String timeOnly = DateFormat('hh:mm a').format(dateTime);

    // معالجة حالة الساعة "00" لتكون "12"
    if (timeOnly.startsWith('00')) {
      timeOnly = timeOnly.replaceFirst('00', '12');
    }
   if (timeOnly.contains("AM") || timeOnly.contains("PM")) {
      List<String> parts = timeOnly.split(' ');
      timeOnly = parts[0]  +parts[1];
    }
    return timeOnly;
  }

  String formatTime(String dateTimeString) {
    // تحليل سلسلة التاريخ والوقت باستخدام مكتبة intl
    DateTime dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTimeString);
    DateTime now = DateTime.now();
    DateTime yesterday = now.subtract(Duration(days: 1));

    // تنسيق الوقت بصيغة 12 ساعة مع AM/PM
    String timeOnly = DateFormat('hh:mm a').format(dateTime);
    // معالجة حالة الساعة "00" لتكون "12"
    if (timeOnly.startsWith('00')) {
      timeOnly = timeOnly.replaceFirst('00', '12');
    }

    // التحقق إذا كانت الرسالة من اليوم السابق
    if (dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day) {
      return "أمس";
    }
    // التحقق إذا كانت الرسالة من نفس اليوم
    else if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      return timeOnly;
    }
    // عرض التاريخ والوقت إذا كانت الرسالة أقدم من اليوم السابق
    else { 
      return DateFormat('d/M/yyyy').format(dateTime);
    }
  }