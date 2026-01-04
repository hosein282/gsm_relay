import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/remote/api_constants.dart';
import '../../../utils/widgets/config.dart';
import 'header_interceptor.dart';

class NetworkModule {

  provideDio() async {
    provideDioBaseOptions();
    BaseOptions options = Get.find();
    Dio dio = Dio(options);
    dio.interceptors.add(HeaderInterceptor());
    // allow self-signed certificate
    if(!kIsWeb) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, host, port) => true;
        return client;
      };
    }
    Get.put(dio,permanent: true);

  }

  providePlatformDio() {
    BaseOptions optionsPlatform = Get.find(tag: "platformOptions");

    Dio platformDio = Dio(optionsPlatform);
    // platformDio.options.contentType = "application/json";

    platformDio.interceptors.add(HeaderInterceptor());
    Get.put(platformDio, tag: "platform",permanent: true);
  }

  provideDioBaseOptions() {
    Get.put(BaseOptions(
        baseUrl: baseUrl,
        // baseUrl: BuildConfig.baseurl,
        //BuildConfig.baseurl ,
        headers: {
          "Accept": "application/json",
          "content-type": "application/json",
          "app_version": Config.appVersion,
        },
        connectTimeout: const Duration(seconds: Config.CONNECTION_TIMEOUT),
        // sendTimeout: const Duration(seconds: Config.CONNECTION_TIMEOUT),
        receiveTimeout: const Duration(seconds: Config.CONNECTION_TIMEOUT)));
  }

}
