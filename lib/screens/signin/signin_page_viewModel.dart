import 'dart:convert';

import 'package:eghame/screens/signin/singin_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:http/http.dart';

import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../data/repo/remote/remote_repository_impl.dart';
import '../../main.dart';
import '../../utils/routing/navigation.dart';
import '../../utils/widgets/api_result.dart';
import '../../utils/widgets/snack_bar.dart';
import '../../utils/widgets/splash_route.dart';
import '../../utils/widgets/util.dart';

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
    ApiResult<User> result = await remoteRepository.userSingIn(phone: phoneController.text.trim(), password: passwordController.text.trim());
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.id != null && result.data!.id!.isNotEmpty) {
          // print(data);

          localRepository.saveUser(result.data!);
          String accessToken = result.data!.token ?? "";
          localRepository.saveToken(accessToken);
          Get.put(result.data!, tag: "user",permanent: true);
          isLoading.value = false;
          AppNavigation().goToHome();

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
  String phone = "";
  signUp() async {
    isLoading.value = true;

    phone = phoneController.text.trim();
    String? err = Util.validateMobile(phone) ;
    if(err !=null){
      CustomSnackBar(status: SnackStatus.error,text: err);
      return;
    }
    ApiResult<User> result = await remoteRepository.userSingUp(phone: phone);
    switch (result.status) {
      case ApiStatus.success:

        if (result.data != null) {
          User user = result.data!;
          localRepository.saveUser(user);
          pageController.jumpToPage(1);
        }
        isLoading.value = false;

        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error'] ?? "خطایی رخ داده");
        isLoading.value = false;

        break;
      case null:
        CustomSnackBar(status: SnackStatus.error, text: "ارتباط با سرور برقرار نشد");
        isLoading.value = false;
        break;
    }
    // print(json.decode(res.toString()));
  }

  clearFields() {
    page = 0;
    phone = "";
    codeController.clear();
    phoneController.clear();
    passwordController.clear();
    repeatPasswordController.clear();
  }

  verifyCode(String code) async {
    isLoading.value = true;
    buttonTitle.value = "تایید";

    ApiResult<User> result = await remoteRepository.verifySingUp(phone: phone, code: code);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null) {
          User user = result.data!;
          userId = user.id!;
          localRepository.saveUser(user);

          String accessToken = result.data!.token!;

          localRepository.saveToken(accessToken);
          pageController.jumpToPage(2);
        }
        isLoading.value = false;

        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        isLoading.value = false;

        break;
      case null:
        isLoading.value = false;
        break;
      // TODO: Handle this case.
    }
  }

  forgetPassword(String phone) async {
    codeSent.value = true;
    buttonTitle.value = "تایید";
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 120), () {
      codeSent.value = false;
    });

    ApiResult<User> result = await remoteRepository.forgetPassword(phone: phone);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null) {
          pageController.jumpToPage(1);
          userId = result.data!.id!;
          CustomSnackBar(status: SnackStatus.success, text: 'یک کد 4 رقمی برای شما ارسال شد');
        }
        isLoading.value = false;

        break;
      case ApiStatus.failure:
        phoneController.clear();
        passwordController.clear();
        repeatPasswordController.clear();

        Get.off(() => SignInPage());

        codeSent.value = false;
        isLoading.value = false;

        break;
      case null:
        codeSent.value = false;
        isLoading.value = false;

        break;
    }
    // print(json.decode(res.toString()));
  }

  verifyRegister(String code) async {
    ApiResult<User> result = await remoteRepository.verifyRegister(phone: phoneController.text, password: passwordController.text);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null) {
          // String accessToken = result.data!.token!;
          // localRepository.saveToken(accessToken);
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

  String resetToken = "";
  verifyForget(String code) async {
    isLoading.value = true;

    ApiResult<User> result = await remoteRepository.verifyForget(code: code, userId: userId);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null) {
          resetToken = result.data!.token!;
          buttonTitle.value = "تایید";
          pageController.jumpToPage(2);
        }
        isLoading.value = false;

        break;
      case ApiStatus.failure:
        var err = jsonDecode(result.error?.message.toString() ?? "");
        CustomSnackBar(status: SnackStatus.error, text: err['error']);
        codeSent.value = false;
        isLoading.value = false;

        break;
      case null:
        codeSent.value = false;
        isLoading.value = false;

      // TODO: Handle this case.
    }
  }

  resetPassword() async {
    ApiResult<User> result = await remoteRepository.resetPassword(phone: phoneController.text, newPassword: repeatPasswordController.text, token: resetToken);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data?.id != null && result.data!.id!.isNotEmpty) {
          CustomSnackBar(status: SnackStatus.success, text: 'رمز شما با موفقیت تغییر کرد');

          await signIn();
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

  validatePhone() {
    String? err = Util.validateMobile(phoneController.text);

    if (err != null) {
      CustomSnackBar(status: SnackStatus.error, text: err);
      return;
    } else {
      if (passwordController.text.isEmpty) {
        CustomSnackBar(status: SnackStatus.error, text: "رمز عبور را وارد نمایید");
        return;
      }
      signIn();
    }
  }
}
