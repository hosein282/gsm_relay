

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
  String localDateTime(){
    var date = DateTime.fromMillisecondsSinceEpoch(this??0 * 1000).add(const Duration(hours: 1));
    Jalali s = date.toJalali();

    return  "${s.formatter.wN} ${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd} ساعت ${s.hour}:${s.minute}:${s.second}";

  }
}