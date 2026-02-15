import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/payment/payment.dart';
import '../../../data/models/user/user.dart';
import '../../../data/repo/remote/remote_repository_impl.dart';
import '../../../utils/routing/navigation.dart';
import '../../../utils/widgets/api_result.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../../utils/widgets/util.dart';

class PayPageViewModel extends GetxController {
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  TextEditingController amountController = TextEditingController();
  RxBool isLoading = false.obs;
  RxString numInWords = "".obs;

  RxString payMethod = "now".obs;

  @override
  onReady() {
    super.onReady();
    amountController.addListener(() => numInWords.value = updateNumToWord(amountController.text));
  }

  @override
  onClose() {
    amountController.clear();
    amountController.removeListener(() {});
    super.onClose();
  }

  String updateNumToWord(String value) {
    return value.numToWord();
  }

  requestPayment() async {
    User user = Get.find(tag: "user");
    if (user.id == null) {
      CustomSnackBar(status: SnackStatus.success, text: "ابتدا وارد حساب کاربری شوید");
      AppNavigation().goToLoginScreen();
      return;
    }
    int? amount = int.tryParse(amountController.text.replaceAll(",", ""));
    if (amount == null || amount == 0) {
      return;
    }
    Payment payment = Payment(amount: amount);
    ApiResult<Payment> result = await remoteRepository.requestPayment(payment: payment);
    switch (result.status) {
      case null:
        CustomSnackBar(text: "خطا در ایجاد پرداخت", status: SnackStatus.error);

        isLoading.value = false;

        break;
      case ApiStatus.success:
        if (result.data != null && result.data!.paymentUrl != null) {
          Util.initLinkStream(result.data!.paymentUrl!);
        } else {
          CustomSnackBar(text: "خطا در ایجاد پرداخت", status: SnackStatus.error);
        }
        isLoading.value = false;
      case ApiStatus.failure:
        CustomSnackBar(text: "خطا در ایجاد پرداخت", status: SnackStatus.error);
        isLoading.value = false;

        break;
    }
  }
}
