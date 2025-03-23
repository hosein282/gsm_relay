

import 'package:shamsi_date/shamsi_date.dart';

extension LocalPhone on String {
  String localizePhone(){
    return "0${substring(3)}";
  }
  String convertHexUnicodeToString() {
    String result = "";
    for (int i = 0; i < this.length; i += 4) {
      String hexChars = this.substring(i, i + 4);
      int codeUnit = int.parse(hexChars, radix: 16);
      result += String.fromCharCode(codeUnit);
    }
    return result;
  }
}


extension LocalTime on int{
  String localDateTime() {
    var date = DateTime.fromMillisecondsSinceEpoch(this * 1000);
    Jalali s = date.toJalali();

    return "${s.formatter.wN} ${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd} ساعت ${s.hour}:${s.minute > 9 ? s.minute : '0${s.minute}'}";
  }

  String passedTime() {
    final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(this * 1000);
    Duration dist = dateTime.difference(DateTime.now()).abs();

    if (dist.inDays > 0 && dist.inDays < 8 && dist.inHours > 24) {
      return "${dist.inDays} روز پیش ";
    } else if (dist.inDays > 7) {
      return "${dist.inDays ~/ 7} هفته پیش ";
    } else if (dist.inDays > 30) {
      return "${dist.inDays / 30} ماه پیش ";
    } else {
      if (dist.inHours == 0) {
        if (dist.inMinutes < 4) {
          return "لحظه ای پیش";
        }
        return "${dist.inMinutes} دقیقه پیش ";
      } else if (dist.inHours > 24) {
        return "${dist.inHours - 24} ساعت پیش ";
      } else {
        return "${dist.inHours} ساعت پیش ";
      }
    }
  }
}


List<String> splitStringByTwoChars(String input) {
  List<String> result = [];
  for (int i = 0; i < input.length; i += 2) {
    int end = (i + 2 < input.length) ? i + 2 : input.length;
    result.add(input.substring(i, end));
  }
  return result;
}

// extension LocalTimeonDate on String{
//   String localDateTime(){
//     var date = DateTime.fromMillisecondsSinceEpoch(this * 1000 );
//     Jalali s = date.toJalali();
//
//     return  "${s.formatter.wN} ${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd} ساعت ${s.hour}:${s.minute}";
//
//   }
// }