import 'dart:io';


import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:eghame/data/constants/build_config.dart';
import 'package:get/get.dart';
import '../remote/api_constants.dart';
import 'header_interceptor.dart';
import 'log_dio.dart';

class NetworkModule {
  provideDio() async {
    provideDioBaseOptions();
    BaseOptions options = Get.find();
    Dio dio = Dio(options);
    dio.httpClientAdapter = BrowserHttpClientAdapter(
      withCredentials: true
    );
    dio.interceptors.add(HeaderInterceptor());
    if(BuildConfig.SHOW_LOG){
    dio.interceptors.add(Logging(dio));
    }


    // allow self-signed certificate
    // (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
    //   final client = HttpClient();
    //   client.badCertificateCallback = (cert, host, port) => true;
    //   return client;
    // };
    Get.put(dio, permanent: true);
  }


  provideDioBaseOptions() {
    Get.put(BaseOptions(
        baseUrl: BuildConfig.BASE_URL,
        extra: {'withCredentials': true},

        // baseUrl: BuildConfig.baseurl,
        //BuildConfig.baseurl ,
        headers: {
          "Accept": "application/json",
          "content-type": "application/json",
          "app_version": BuildConfig.VERSION_NAME,
        },
        connectTimeout: const Duration(seconds: BuildConfig.CONNECTION_TIMEOUT),
        // sendTimeout: const Duration(seconds: BuildConfig.CONNECTION_TIMEOUT),
        receiveTimeout: const Duration(seconds: BuildConfig.CONNECTION_TIMEOUT)));
  }
}
