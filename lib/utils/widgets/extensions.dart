import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:shamsi_date/shamsi_date.dart';

extension ListExtensions on List<double> {
  double average() {
    if (isEmpty) return 0;
    return reduce((a, b) => a + b) / length;
  }
}

extension LocalPhone on String {
  String localizePhone() {
    return "0${substring(3)}";
  }

  String localDateTime() {
    var date = DateTime.parse(this);
    Jalali s = DateTimeExtensions(date).toJalali();
    return "${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd}";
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

  String numToWord({bool? isMoney = true}) {
    String inputNumber = replaceAll(",", "");

    if (length < 3) {
      return "";
    }

    try {
      int number = int.tryParse(inputNumber) ?? 0;
      if (number == 0) {
        return "صفر";
      }
      String fullNumber = inputNumber + "0";
      for (var i = 0; i < 16 - (fullNumber.length); i++) {
        inputNumber = "0" + inputNumber;
      }
      fullNumber = inputNumber;

      int trillion = int.parse(fullNumber.substring(0, 3));
      int billions = int.parse(fullNumber.substring(3, 6));
      int millions = int.parse(fullNumber.substring(6, 9));
      int hundredThousands = int.parse(fullNumber.substring(9, 12));
      int thousands = int.parse(fullNumber.substring(12, 15));

      String checkTrillion;

      switch (trillion) {
        case 0:
          checkTrillion = "";
          break;
        case 1:
          checkTrillion = _convertNum(trillion) + " تریلیون ";
          break;
        default:
          checkTrillion = _convertNum(trillion) + " تریلیون و";
      }
      String result = checkTrillion;

      String checkBillions;

      switch (billions) {
        case 0:
          checkBillions = "";
          break;
        default:
          checkBillions = _convertNum(billions) + " میلیارد و";
      }
      result += checkBillions;

      String checkMillions;

      switch (millions) {
        case 0:
          checkMillions = "";
          break;
        default:
          checkMillions = _convertNum(millions) + " میلیون و";
      }
      result = result + checkMillions;

      String checkHundredThousands;
      switch (hundredThousands) {
        case 0:
          checkHundredThousands = "";
          break;
        case 1:
          checkHundredThousands = "هزار و";
          break;
        default:
          checkHundredThousands = _convertNum(hundredThousands) + " هزار و";
      }
      result = result + checkHundredThousands;

      String checkThousand;
      checkThousand = _convertNum(thousands);
      result = result + checkThousand;

      if (result.endsWith(" و")) {
        result = result.substring(0, result.length - 2);
      }

      return (isMoney??true) ? result + " تومان" : result;
    } on FormatException catch (e) {
      return "فرمت ورودی اشتباه است.";
    }
  }

  static String _convertNum(int number) {
    List<String> tensNames = ["", " ده و", " بیست و", " سی و", " چهل و", " پنجاه و", " شصت و", " هفتاد و", " هشتاد و", " نود و"];

    List<String> numNames = [
      "",
      " یک",
      " دو",
      " سه",
      " چهار",
      " پنج",
      " شش",
      " هفت",
      " هشت",
      " نه",
      " ده",
      " یازده",
      " دوازده",
      " سیزده",
      " چهارده",
      " پانزده",
      " شانزده",
      " هفده",
      " هجده",
      " نوزده"
    ];

    List<String> thousandsNames = ["", " صد و", " دویست و", " سیصد و", " چهارصد و", " پانصد و", " ششصد و", " هفتصد و", " هشتصد و", " نهصد و"];
    String soFar;
    if (number % 100 < 20) {
      soFar = numNames[number % 100];
      number = number ~/ 100;
    } else {
      soFar = numNames[number % 10];
      number = number ~/ 10;
      soFar = tensNames[number % 10] + soFar;
      number = number ~/ 10;
    }
    if (number == 0) {
      if (soFar.endsWith(" و")) {
        soFar = soFar.substring(0, soFar.length - 2);
      }
      return soFar;
    }
    var str = "";
    str = (thousandsNames[number] + soFar);
    if (str.endsWith(" و") || str.endsWith("و ")) {
      str = str.substring(0, str.length - 2);
    }
    return str;
  }

}



extension CurrencyFormat on double{
  String priceFormatter(){
    var formatter = NumberFormat('#,###,000');
    String val =  this.toString().split(".").first;
    if(val == "0" || val.isEmpty) return "0";
    return formatter.format(int.tryParse(val)??0);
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
extension LocalTimeonDate on DateTime{
  String localDateTime(){

    Jalali s = toJalali();

    return  "${s.formatter.wN} ${s.formatter.yyyy}/${s.formatter.mm}/${s.formatter.dd}";

  }
}
