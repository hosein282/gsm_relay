



//  import 'dart:convert';
//
// import 'package:encrypt/encrypt.dart';
//
// import '../../data/repo/remote/api_constants.dart';
//
// class EncryptHelper {
//    static String encryptJson(Map<String,dynamic> myObject){
//      String jsonString = jsonEncode(myObject);
//
//      final encrypter = Encrypter(AES(key));
//      final encrypted = encrypter.encrypt(jsonString, iv: iv);
//      return encrypted.base64;
//    }
// }