import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/models/token/token.dart';
import 'package:dio/dio.dart' as dio;

import 'package:gsm_relay/data/repo/remote/remote_repository_impl.dart';
import 'package:gsm_relay/screens/signin/singin_page.dart';
import 'package:gsm_relay/screens/signin/verify_code.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:http/http.dart';
import 'package:wifi_iot/wifi_iot.dart';

import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../main.dart';
import '../../utils/widgets/snack_bar.dart';
import '../../utils/widgets/splash_route.dart';
import '../register_device/profile_select.dart';

class SignInPageViewmodel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  PageController pageController = PageController();
  int page = 0;
  TextEditingController codeController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController repeatPasswordController = TextEditingController();
  RxBool isLoading = false.obs;
  RxBool codeSent = false.obs;

  String userId = '';
  RxString buttonTitle = 'ارسال کد'.obs;
  bool isRegister = false;

  @override
  onReady() async {
    page = 0;
    codeController.clear();
    phoneController.clear();
    passwordController.clear();
    repeatPasswordController.clear();
    super.onReady();
  }

  @override
  onClose() {
    page = 0;
    super.onClose();
  }

  signIn() async {
    isLoading.value = true;
    ApiResult<dio.Response> result = await remoteRepository.userSingIn(phone: phoneController.text.trim(), password: passwordController.text.trim());
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null) {
          var data = jsonDecode(result.data.toString());
          // print(data);
          localRepository.saveUser(User.fromJson(data['user']));
          String accessToken = data['accessToken'];
          String refreshToken = data['refreshToken'];
          localRepository.saveToken(accessToken);
          localRepository.saveRefreshToken(refreshToken);
          isLoading.value = false;
          MyRouter().routeIntro();

          // getMyDevices(result.data!.user!.id);
        }
        break;
      case ApiStatus.failure:
        isLoading.value = false;

        break;
      case null:
        isLoading.value = false;

        CustomSnackBar(status: SnackStatus.error, text: "ارتباط با سرور برقرار نشد");

      // TODO: Handle this case.
    }
  }

  signUp() async {
    isLoading.value = true;

    String phone = phoneController.text.trim();
    ApiResult<dio.Response> result = await remoteRepository.userSingUp(phone: phoneController.text);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          User user = User(id: data['id'], phone: phone);
          userId = user.id!;
          localRepository.saveUser(user);

          // Get.off(DeviceSelect(profiles: [],));
          pageController.jumpToPage(1);

          // Get.off(VerifyCode());
          isLoading.value = false;
        }
        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        isLoading.value = false;

        break;
      case null:
        CustomSnackBar(status: SnackStatus.error, text: "ارتباط با سرور برقرار نشد");
        isLoading.value = false;

      // TODO: Handle this case.
    }
    // print(json.decode(res.toString()));
  }
  clearFields(){
    page = 0;
    codeController.clear();
    phoneController.clear();
    passwordController.clear();
    repeatPasswordController.clear();

  }
  verifyCode(String code) async {
    isLoading.value = true;
    buttonTitle.value = "تایید";

    ApiResult<dio.Response> result = await remoteRepository.verifySingUp(id: userId, code: code);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          String accessToken = data['accessToken'];
          // String refreshToken = data['refreshToken'];
          localRepository.saveToken(accessToken);
          // localRepository.saveRefreshToken(refreshToken);
          pageController.jumpToPage(2);

          // Get.off(DeviceSelect(
          //   profiles: [],
          // ));
          isLoading.value = false;
          // CustomSnackBar(status: SnackStatus.success, text: 'ثبت نام با موفقیت انجام شد');
        }
        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        isLoading.value = false;

        break;
      case null:
        isLoading.value = false;

      // TODO: Handle this case.
    }
    // print(json.decode(res.toString()));
  }

  forgetPassword(String phone) async {
    pageController.jumpToPage(1);
    codeSent.value = true;
    buttonTitle.value = "تایید";

    Future.delayed(const Duration(seconds: 120), () {
      codeSent.value = false;
    });

    ApiResult<dio.Response> result = await remoteRepository.forgetPassword(phone: phone);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          CustomSnackBar(status: SnackStatus.success, text: data['message'] ?? 'یک کد 4 رقمی برای شما ارسال شد');
        }
        break;
      case ApiStatus.failure:
        phoneController.clear();
        passwordController.clear();
        repeatPasswordController.clear();

        Get.off(() => SignInPage());

        codeSent.value = false;

        break;
      case null:
        codeSent.value = false;

      // TODO: Handle this case.
    }
    // print(json.decode(res.toString()));
  }

  verifyRegister(String code) async {
    ApiResult<dio.Response> result = await remoteRepository.verifyRegister(phone: phoneController.text, password: passwordController.text);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          String accessToken = data['accessToken'];
          String refreshToken = data['refreshToken'];
          localRepository.saveToken(accessToken);
          localRepository.saveRefreshToken(refreshToken);
          // Get.put(user, tag: "user");

          buttonTitle.value = "تایید";
          clearFields();
          MyRouter().routeIntro();
        }
        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        codeSent.value = false;

        break;
      case null:
        codeSent.value = false;

      // TODO: Handle this case.
    }
  }

  verifyForget(String code) async {
    ApiResult<dio.Response> result = await remoteRepository.verifyForget(phone: phoneController.text, code: code);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          String accessToken = data['accessToken'];
          localRepository.saveToken(accessToken);
          buttonTitle.value = "تایید";
          pageController.jumpToPage(2);
        }
        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        codeSent.value = false;

        break;
      case null:
        codeSent.value = false;

      // TODO: Handle this case.
    }
  }

  resetPassword() async {
    ApiResult<dio.Response> result = await remoteRepository.resetPassword(phone: phoneController.text, newPassword: repeatPasswordController.text);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data['success']) {
          var data = result.data!.data;
          String accessToken = data['accessToken'];
          String refreshToken = data['refreshToken'];
          localRepository.saveToken(accessToken);
          localRepository.saveRefreshToken(refreshToken);
          localRepository.saveUser(User.fromJson(data['user']));
          CustomSnackBar(status: SnackStatus.success, text: 'رمز شما با موفقیت تغییر کرد');

          MyRouter().routeIntro();
        }
        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        codeSent.value = false;

        break;
      case null:
        codeSent.value = false;

      // TODO: Handle this case.
    }
  }

  bool validatePassword() {
    if (passwordController.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: 'رمز را وارد نمایید');

      return false;
    }
    if (repeatPasswordController.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: 'تکرار رمز را وارد نمایید');

      return false;
    }

    if (passwordController.text != repeatPasswordController.text) {
      CustomSnackBar(status: SnackStatus.error, text: 'تکرار رمز مطابقت ندارد');

      return false;
    }
    return true;
  }
}
