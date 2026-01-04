import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:shamsi_date/shamsi_date.dart';

extension ListExtensions on List<double> {
  double average() {
    if (isEmpty) return 0;
    return reduce((a, b) => a + b) / length;
  }

  double max() {
    if (isEmpty) return 0;
    return reduce((curr, next) => curr > next? curr: next);
  }
}



extension LocalPhone on String {
  String localizePhone() {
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

extension LocalTime on int {
  String localDateTime() {
    var date = DateTime.fromMillisecondsSinceEpoch(this * 1000);
    Jalali s = date.toJalali();

    return "${s.formatter.wN} ${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd} ساعت ${s.hour}:${s.minute > 9 ? s.minute : '0${s.minute}'}";
  }

  String passedTime() {
    final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(this * 1000);
    var now =  DateTime.now();
    Duration dist = now.difference(dateTime);
    if (dist.inDays > 60) {
      return "هیچ وقت";
    } else if (dist.inDays > 0 && dist.inDays < 8 && dist.inHours > 24) {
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
  if (input.length < 2) {
    input += "0";
  }
  for (int i = 0; i < input.length; i += 2) {
    int end = (i + 2 < input.length) ? i + 2 : input.length;
    result.add(input.substring(i, end));
  }
  return result;
}
extension GlobalKeyExtension on GlobalKey {
  Rect? get globalPaintBounds {
    final renderObject = currentContext?.findRenderObject();
    final translation = renderObject?.getTransformTo(null).getTranslation();
    if (translation != null && renderObject?.paintBounds != null) {
      final offset = Offset(translation.x, translation.y);
      return renderObject!.paintBounds.shift(offset);
    } else {
      return null;
    }
  }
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
