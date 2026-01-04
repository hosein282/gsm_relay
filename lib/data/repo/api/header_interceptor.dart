import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:gsm_relay/screens/signin/singin_page.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:wifi_iot/wifi_iot.dart';
import '../local/local_source_application_impl.dart';

class HeaderInterceptor extends QueuedInterceptorsWrapper {
  bool refreshTokenInProgress = false;
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    String? accessToken = localRepository.getToken();

    options.headers["startAt"] = DateTime.now().microsecondsSinceEpoch;
    if (accessToken != null && accessToken!.isNotEmpty && (options.headers["token"] == null || (options.headers["token"] as String).isEmpty)) {
      // String? token = await localRepository.getAccessToken();
      options.headers["Authorization"] = "Bearer $accessToken";
    if(kDebugMode)  print(accessToken);
      // print(options.headers["Authorization"]);
    } else {
      options.headers.remove("token");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
    // var currentTime = DateTime.now().microsecondsSinceEpoch;
    // var startAt = response.requestOptions.headers["startAt"];
    // var responseTime = currentTime - startAt;
    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    int statusCode = err.response?.statusCode ??  0;
    if( (err.type == DioExceptionType.connectionError) ){
      statusCode = 4033;
    }
    String message = err.response?.statusMessage ?? "";
    var data = err.requestOptions.data ?? "";

    // String accessToken = Get.find(tag: "TOKEN");
  if(kDebugMode)  print("Error => ${err.response?.data}");

    /// 401 on Web
    if (statusCode == 409) {
      Get.off(SignInPage());
      CustomSnackBar(status: SnackStatus.error,text: 'این شماره قبلا ثبت نام شده، لطفا وارد شوید یا فراموشی رمز عبور را بزنید');
    }
   else if (statusCode == 401) {
      /// 401 on Web
      if (kIsWeb) {
        await localRepository.wipe();
        Get.offAll(Splash());
        CustomSnackBar(status: SnackStatus.error,text: 'لطفا دوباره وارد شوید');
      }
      if (await refreshToken()) {
        RequestOptions options = err.response!.requestOptions;
        final Dio _dio = Get.find();
      if(kDebugMode)  print("+++++++++++++++++ AFTER REFRESH TOKEN SUCCESS +++++++++++++++++++");
        // _dio.interceptors.requestLock.unlock();
        // _dio.interceptors.errorLock.unlock();
        // _dio.interceptors.responseLock.unlock();
        refreshTokenInProgress = false;
        // String? token = await localRepository.getAccessToken();
        if (options.path == "/auth/token") {
          return;
        }
        String? accessToken = localRepository.getToken();
        err.requestOptions.headers["Authorization"] = "Bearer $accessToken";
        final opts = Options(method: err.response!.requestOptions.method, headers: err.requestOptions.headers);
        if (data != null) {
          final retryRequest = await _dio.request(options.path,
              options: opts, data: data, queryParameters: err.requestOptions.queryParameters);
          return handler.resolve(retryRequest);
        } else {
          final retryRequest =
          await _dio.request(options.path, options: opts, queryParameters: err.requestOptions.queryParameters);
          return handler.resolve(retryRequest);
        }
      }
    } else if (statusCode == 460 && !refreshTokenInProgress) {
      /// TODO
      final Dio _dio = Get.find();
      _dio.interceptors.clear();
      _dio.interceptors.add(HeaderInterceptor());
      Get.put(_dio, permanent: true);
    } else if (statusCode == 401 && !refreshTokenInProgress && err.response?.data["message"] != "کاربر فعالی یافت نشد") {
      refreshTokenInProgress = true;
    } else if ((statusCode == 401 || statusCode == 406) && refreshTokenInProgress && err.response?.data["message"] != "کاربر فعالی یافت نشد") {
      if (err.requestOptions.path.contains("/auth/token")) {
        return;
      }
      Future.delayed(const Duration(seconds: 2), () async {
        final Dio _dio = Get.find();
        String accessToken = Get.find(tag: "TOKEN");
        RequestOptions options = err.response!.requestOptions;

        err.requestOptions.headers["Authorization"] = "Bearer $accessToken";
      if(kDebugMode)  print(accessToken);
      });
      // super.onError(err, handler);
      return;
    }else if(statusCode == 4033){
      final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
      connectivityResult.forEach((e)=>print(e));
      if(connectivityResult.contains( ConnectivityResult.mobile)){
       // await WiFiForIoTPlugin.forceWifiUsage(false);

       RequestOptions options = err.response!.requestOptions;

       final opts = Options(method: err.response!.requestOptions.method, headers: err.requestOptions.headers);
       if (data != null) {
         final Dio _dio = Get.find();

         final retryRequest = await _dio.request(options.path,
             options: opts, data: data, queryParameters: err.requestOptions.queryParameters);
         return handler.resolve(retryRequest);
       }
      }

    }
   else {
      refreshTokenInProgress = false;
      super.onError(err, handler);
    }
  }

  Future<bool> refreshToken() async {
    BaseOptions options = Get.find();
    // options.headers["Authorization"] = "Bearer ${GetStorage().read("ACCESS_TOKEN")}";
    // options.headers["host"] = BuildConfig.CLIENT_ADDRESS;
    // options.headers["x-naming-convention"] = "camel-case";
    // options.headers["content-type"] = "application/json";

    Dio dio = Dio(options);

    /// Get Token
    try {
      // String token = Get.find(tag: "TOKEN");
      String? token = localRepository.getRefreshToken();

      var body = {"token": token};
      if(!kIsWeb) {
        (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
          final client = HttpClient();
          client.badCertificateCallback = (cert, host, port) => true;
          return client;
        };
      }
      Response response = await dio.post(
        'api/refresh-token',
        data: body,
      );
      var accessToken = (response.data as Map<String, dynamic>)["accessToken"] ?? "";
      var refreshToken = (response.data as Map<String, dynamic>)["refreshToken"] ?? "";
      await localRepository.saveToken(accessToken);
      await localRepository.saveRefreshToken(refreshToken);
      return true;
    } on DioException catch (error, e) {
      // await GetStorage().erase();
      if (error.response?.statusCode == 401) {
        localRepository.wipe();
        Get.offAll(SignInPage());
        CustomSnackBar(status: SnackStatus.error,text: 'لطفا دوباره وارد شوید');
        return false;
      } else if (error.response?.statusCode == 403) {
        return false;
      }
      return false;
    }
  }
}
