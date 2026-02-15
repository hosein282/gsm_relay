
import "package:web/web.dart";

import '../../data/constants/build_config.dart';

abstract class Util {
  static prints(String data) {
    if (BuildConfig.SHOW_LOG) {
      print(data);
    }
  }

  static String convertSecToHumanDate(int second) {
    if (second > 0) {
      int hour = (second / 3600).truncate();
      second = (second % 3600).truncate();
      int minute = (second / 60).truncate();
      second = (second % 60).truncate();

      String hourStr = hour.toString().padLeft(2, "0");
      String minuteStr = minute.toString().padLeft(2, "0");
      String secondStr = second.toString().padLeft(2, "0");
      return "$hourStr:$minuteStr:$secondStr";
    } else {
      return "";
    }
  }

  static bool isValidIranianMobile(String phone) {
    // الگوی شماره موبایل‌های ایرانی
    RegExp iranianMobileRegex = RegExp(r'^09[0-9]{9}$');
    return iranianMobileRegex.hasMatch(phone);
  }

  static bool isStrongPassword(String password) {
    // حداقل 6 کاراکتر، شامل حروف بزرگ و کوچک، اعداد و کاراکترهای خاص
    RegExp strongPasswordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$');
    return strongPasswordRegex.hasMatch(password);
  }


 // static Future<void> launchMyUrl(String url) async {
 //   final Uri _url = Uri.parse('url');
 //
 //   if(!await launchUrl(_url,    mode: LaunchMode.externalApplication)){
 //     throw Exception('Could not launch $_url');
 //
 //   }
 //  }
  static String? validateMobile(String value) {
    String pattern = r'(^\+?09[0-9]{9}$)';
    RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return "شماره تلفن الزامی است";
    } else if (!regExp.hasMatch(value)) {
      return "لطفا یک شماره صحیح وارد نمایید";
    }
    return null;
  }

  static initLinkStream(String url) {
    window.location.href = url; // کاربر مستقیماً میره به درگاه
  }


}
