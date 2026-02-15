import 'dart:io';
import 'package:dio/browser.dart';
import 'package:http/browser_client.dart';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get/get.dart' hide Response;
import '../../../screens/signin/singin_page.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../models/token/token.dart';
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

      // print(options.headers["Authorization"]);
    } else {
      options.headers.remove("token");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
    var currentTime = DateTime.now().microsecondsSinceEpoch;
    var startAt = response.requestOptions.headers["startAt"];
    var responseTime = currentTime - startAt;
    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    int statusCode = err.response?.statusCode ?? 0;
    print(statusCode);
    if ((err.type == DioExceptionType.connectionError)) {
      statusCode = 4033;
    }
    String message = err.response?.statusMessage ?? "";
    var data = err.requestOptions.data ?? "";

    // String accessToken = Get.find(tag: "TOKEN");
    print("Error => ${err.response}");

    /// 401 on Web
    // if (statusCode == 409) {
    //   Get.off(SignInPage());
    //   CustomSnackBar(status: SnackStatus.error, text: 'این شماره قبلا ثبت نام شده، لطفا وارد شوید یا فراموشی رمز عبور را بزنید');
    // }
     if (statusCode == 401) {
      if (await refreshToken()) {
        RequestOptions options = err.response!.requestOptions;
        final Dio _dio = Get.find();
        _dio.httpClientAdapter = BrowserHttpClientAdapter(withCredentials: true);
        print("+++++++++++++++++ AFTER REFRESH TOKEN SUCCESS +++++++++++++++++++");
        // _interceptors.requestLock.unlock();
        // _interceptors.errorLock.unlock();
        // _dio.interceptors.responseLock.unlock();
        refreshTokenInProgress = false;
        // String? token = await localRepository.getAccessToken();
        if (options.path == "api/auth/refresh-token") {
          print("+++++++++++++++++ return");

          return;
        }
        String? accessToken = localRepository.getToken();
        err.requestOptions.headers["Authorization"] = "Bearer $accessToken";
        final opts = Options(method: err.response!.requestOptions.method, headers: err.requestOptions.headers);
        if (data != null) {
          final retryRequest = await _dio.request(options.path, options: opts, data: data, queryParameters: err.requestOptions.queryParameters);
          return handler.resolve(retryRequest);
        } else {
          final retryRequest = await _dio.request(options.path, options: opts, queryParameters: err.requestOptions.queryParameters);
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
        print(accessToken);
      });
      // super.onError(err, handler);
      return;
    } else {
      refreshTokenInProgress = false;
      super.onError(err, handler);
    }
  }

  Future<bool> refreshToken() async {
    print("+++++++++++++++++  REFRESH TOKEN  +++++++++++++++++++");

    BaseOptions options = Get.find();
    refreshTokenInProgress = true;
    Dio _dio = Dio(options);

    /// Get Token
    try {
      // String token = Get.find(tag: "TOKEN");
      String? token = localRepository.getToken();
      print("token : ${token}");
      var body = {"token": token};

      // (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      //   final client = HttpClient();
      //   client.badCertificateCallback = (cert, host, port) => true;
      //   return client;
      // };

      Response response = await _dio.post('api/auth/refresh-token', data: body, options: Options(extra: {'withCredentials': true}));
      print("response => ${response.statusCode}");
      print("response => ${response.headers}");
      print("response => ${response.data}");
      var accessToken = (response.data as Map<String, dynamic>)["accessToken"] ?? "";
      // var refreshToken = (response.data as Map<String, dynamic>)["refreshToken"] ?? "";
      await localRepository.saveToken(accessToken);
      // await localRepository.saveRefreshToken(refreshToken);
      return true;
    } on DioException catch (error, e) {
      // await GetStorage().erase();
      if (error.response?.statusCode == 401) {
        print("+++++++++++++++++ error.response?.statusCode == 401");

        localRepository.wipe();
        Get.offAll(SignInPage());
        CustomSnackBar(status: SnackStatus.error, text: 'لطفا دوباره وارد شوید');
        return false;
      } else if (error.response?.statusCode == 403) {
        return false;
      }
      return false;
    }
  }
}
