import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/convertSmsToJson.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/data/repo/local/local_source_application_impl.dart';
import 'package:gsm_relay/screens/home/set_timer.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:telephony/telephony.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/input.dart';
import '../../data/models/relay/profile.dart';
import '../../data/models/relay/relay.dart';
import '../../data/repo/sms/sms_helper_impl.dart';
import '../../main.dart';

class HomeViewModel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  Profile device = Profile();
  SmsHelperImpl smsHelper = Get.find(tag: "smsHelper");

  PageController pageController = PageController(initialPage: 0);
  PageController startHPageController = PageController(viewportFraction: 0.15);
  PageController startMPageController = PageController(viewportFraction: 0.15);
  PageController endHPageController = PageController(viewportFraction: 0.15);
  PageController endMPageController = PageController(viewportFraction: 0.15);
  PageController perHPageController = PageController(viewportFraction: 0.15);
  PageController tempPageController = PageController(viewportFraction: 0.15, initialPage: 40);

  TextEditingController deviceNameController = TextEditingController();
  TextEditingController labelController = TextEditingController();
  RxBool labelIsEdited = false.obs;

  RxBool isLoading = false.obs;
  List inputTypes = [
    "disable",
    "security",
    "pump",
  ];
  int selectedGate = 0;
  Rx<InputType> inputType = InputType.disable.obs;
  Rx<TimerType> timerType = TimerType.temp.obs;
  Rx<TempType> tempType = TempType.fan.obs;
  RxList<int> days = [-1, -1, -1, -1, -1, -1, -1].obs;
  // Duration startDuration = Duration();
  RxInt selectedPage = 1.obs;
  RxInt selectedName = 0.obs;
  // Duration endDuration = Duration();
  // Duration perDuration = Duration();
  RxString description = "".obs;

  RxInt startH = 0.obs;
  RxInt startM = 0.obs;
  RxInt endH = 0.obs;
  RxInt endM = 0.obs;
  RxInt perH = 0.obs;
  RxInt temp = 0.obs;

  @override
  onReady() {
    super.onReady();
    deviceNameController.value = TextEditingValue(text: (device.name ?? "").isEmpty ? "کلید هوشمند" : (device.name ?? ""));
  }

  clearForm() {
    startH.value = 0;
    startM.value = 0;
    endH.value = 0;
    endM.value = 0;
    perH.value = 0;
  }

  getLocalData() {}

  void toggleRelay(int index) async {
    Relay relay = device.relays![index];
    device.relays![index].isLoading = true;

    print(relay.state);

    smsHelper.sendSms(device.phone!, relay.state! ? "R${index + 1}off" : "R${index + 1}on");

    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;

      print("complete state: ${smsState.value}");
      // Handle message
      print(message.body);
      if (message.address != device.phone!) {
        return;
      } else if (!relay.state! && message.body!.contains("روشن")) {
        device.relays![index].state = true;
        update();
      } else if (relay.state! && message.body!.contains("خاموش")) {
        device.relays![index].state = false;
        update();
      }

      updateLocalData(relays: device.relays, inputs: device.inputs, date: message.date ?? DateTime.now().millisecondsSinceEpoch);
      device.relays![index].isLoading = false;
    });
  }

  setTimer(int index) {
    RelayTimer timer;
    if (device.relays![index].timer != null) {
      timer = device.relays![index].timer!;
    } else {
      return;
    }

    Get.to(() => SetTimer(
          selectedRelay: index,
        ));

    // label
    labelController.text = device.relays![index].label ?? "";

    if (device.name != null && device.name!.contains("06")) {
      deviceNameController.text = device.name!.convertHexUnicodeToString();
    } else {
      deviceNameController.text = device.name!;
    }

    days.clear();
    //set days
    if (timer.days != null && timer.days!.isNotEmpty && timer.days!.length == 7) {
      days.value = timer.days ?? [-1, -1, -1, -1, -1, -1, -1];
    } else {
      days.value = [-1, -1, -1, -1, -1, -1, -1];
    }
    // set type
    timerType.value = timer.type ?? TimerType.disable;
    if (timer.type == TimerType.startStop) {
      pageController = PageController(initialPage: 2);
    }
    if (timer.type == TimerType.interval) {
      pageController = PageController(initialPage: 1);
    }
    if (timer.type == TimerType.temp) {
      pageController = PageController(initialPage: 0);
    } else {
      pageController = PageController(initialPage: 3);
    }

    //set hour & min
    startH.value = timer.startH ?? 0;
    startM.value = timer.startM ?? 0;
    endH.value = timer.endH ?? 0;
    endM.value = timer.endM ?? 0;

    startHPageController = PageController(viewportFraction: 0.15, initialPage: (timer.startH ?? 0) - 1);
    startMPageController = PageController(viewportFraction: 0.15, initialPage: (timer.startM ?? 0) - 1);
    endHPageController = PageController(viewportFraction: 0.15, initialPage: (timer.endH ?? 0) - 1);
    endMPageController = PageController(viewportFraction: 0.15, initialPage: (timer.endM ?? 0) - 1);
    perHPageController = PageController(viewportFraction: 0.15, initialPage: timer.perH ?? 0);
    tempPageController = PageController(viewportFraction: 0.15, initialPage: timer.temperature ?? 0);

    // startDuration = Duration(hours: timer.startH ?? 0, minutes: timer.startM ?? 0);
    // endDuration = Duration(hours: timer.endH ?? 0, minutes: timer.endM ?? 0);
    // perDuration = Duration(
    //   hours: timer.perH ?? 0,
    // );
  }

  setType(TimerType t) {
    timerType.value = t;
    startH.value = 0;
    startH.value = 0;
    endH.value = 0;
    endM.value = 0;
    perH.value = 0;
    if (t == TimerType.interval) {
    } else {}
    pageController.jumpToPage(t == TimerType.startStop
        ? 2
        : t == TimerType.interval
            ? 1
            : t == TimerType.disable
                ? 3
                : 0);
  }

  setInputType(InputType type) {
    inputType.value = type;
  }

  setTempType(TempType type) {
    tempType.value = type;
  }

  setOutputType(int i, int selectedRelay) {
    selectedName.value = i;
    device.relays![selectedRelay].type = type[i]["name"];
    updateLocalData(date: device.lastUpdate!, relays: device.relays);
  }

  updateDays(int index) {
    if (days[index] == -1) {
      days[index] = index;
    } else {
      days[index] = -1;
    }
  }

  saveTimer(int index) {
    String timer = "";

    // set Days
    String day = "";
    for (var d in days) {
      day += d != -1 ? d.toString() : "*";
    }
    String time = "/";
    int startH = 0;
    int startM = 0;
    int endH = 0;
    int endM = 0;
    int perH = 0;
    // set type
    if (timerType.value == TimerType.startStop) {
      int startH = 0;
      int startM = 0;
      int endH = 0;
      int endM = 0;

      startH = this.startH.value - 1;
      startM = this.startM.value - 1;
      endH = this.endH.value - 1;
      endM = this.endM.value - 1;

      time += "${startH < 10 ? "0$startH" : startH}:${startM < 10 ? "0$startM" : startM}";
      time += "${endH < 10 ? "0$endH" : endH}:${endM < 10 ? "0$endM" : endM}";

      if (startH >= endH && startM >= endM) {
        CustomSnackBar(status: SnackStatus.error, text: "ساعت پایان نباید از ساعت آغاز زودتر باشد");
        return;
      }
    } else if (timerType.value == TimerType.interval) {
      startH = this.startH.value - 1;
      startM = this.startM.value - 1;

      perH = this.perH.value + 1;

      time += "${perH < 10 ? "0$perH" : perH}/${startH < 10 ? "0$startH" : startH}:${startM < 10 ? "0$startM" : startM}";
    } else if (timerType.value == TimerType.temp) {
      time = "${tempType.value == TempType.fan ? "c" : "h"}${temp.value - 38}";
    } else {
      timer = "";
    }
    print("d====${day}");
    print("t=====${time}");
    timer = "${day}${time}";
    print("=====${timer}");

    if (device.relays![index].timer!.timer != timer) {
      if (timerType.value == TimerType.temp) {
        submitTimer("${time}", index);
      } else {
        submitTimer("${day}${time}", index);
      }
    } else {
      Get.back();
    }
  }

  void submitTimer(String timer, int index) {
    smsHelper.sendSms(device.phone!, "t${index + 1}=$timer");
    isLoading.value = true;

    Future.delayed(Duration(seconds: 85), () {
      if (smsState.value != SmsState.complete) {
        CustomSnackBar(status: SnackStatus.error, text: "پاسخی از دستگاه دریافت نشد، لطفاٌ از شارژ بودن سیم کارت دستگاه مطمین شوید");
        return isLoading.value = false;
      }
    });
    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;
      // Handle message
      if (message.address != device.phone!) {
        return;
      } else if (message.body!.contains("فعال شد")) {
        print(message.body);

        device.relays![index].timer = RelayTimer(timer: timer);
        updateLocalData(relays: device.relays, inputs: device.inputs, date: message.date ?? DateTime.now().millisecondsSinceEpoch);
        Get.back();
        CustomSnackBar(status: SnackStatus.success, text: "تایمر با موفقیت ثبت شد");
        isLoading.value = false;
      }
    });
  }

  void syncDevice() async {
    isLoading.value = true;
    String phone = device.phone ?? "";
    if (!kIsWeb) {
      isLoading.value = await smsHelper.sendSms(phone, "P") ?? false;

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        // Handle message
        print(message.body);
        if (message.address != phone || message.body == null) {
          return;
        }
        if (message.address == phone && message.body!.contains("ثبت شد")) {
          // telephony.sendSms(
          //     to: phone,
          //     message: "r"
          // );
        } else {
          device = convertToJson(message.body ?? "");
          updateLocalData(
              relays: device.relays,
              inputs: device.inputs,
              date: message.date ?? DateTime.now().millisecondsSinceEpoch,
              temperature: device.temperature,
              signal: device.signal,
              operator: device.operator);
        }
      });
    }
  }

  updateLocalData({String? name, List<Relay>? relays, List<Input>? inputs, required int date, String? operator, int? signal, double? temperature}) {
    var deviceNew = Profile(
        name: name ?? device.name,
        phone: device.phone ?? device.phone,
        relays: relays ?? device.relays,
        lastUpdate: date,
        operator: operator ?? device.operator,
        signal: signal?? device.signal,
        temperature: temperature?? device.temperature,
        inputs: device.inputs?? device.inputs);
    device = deviceNew;
    update();
    localRepository.saveDeviceData(deviceNew);
  }

  editDeviceLabel() {
    device.name = deviceNameController.text;
    updateLocalData(name: deviceNameController.text, relays: device.relays, date: device.lastUpdate ?? DateTime.now().millisecondsSinceEpoch);
    update();
  }

  editLabel(int index) {
    if (labelController.text.length < 3) {
      CustomSnackBar(status: SnackStatus.error, text: "طول نام خروجی حداقل 3 حرف باشد");
      return;
    }
    if (labelController.text.length > 12) {
      CustomSnackBar(status: SnackStatus.error, text: "طول نام خروجی حداکثر 12 حرف باشد");
      return;
    }
    String message = "l${index + 1}=";
    // bool isPersian = persianReg.hasMatch(labelController.text);
    // if (isPersian) {
    //   String formattedString = labelController.text.runes.map((int codePoint) => codePoint.toRadixString(16).padLeft(4, '0')).join();
    //   print(formattedString);
    //   message += formattedString;
    // } else {
    message += labelController.text;
    // }

    smsHelper.sendSms(device.phone!, message);
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 85), () {
      if (smsState.value != SmsState.complete) {
        CustomSnackBar(status: SnackStatus.error, text: "پاسخی از دستگاه دریافت نشد، لطفاٌ از شارژ بودن سیم کارت دستگاه مطمین شوید");
        return isLoading.value = false;
      }
    });
    smsHelper.listenIncomingSms((SmsMessage message) {
      // Handle message
      if (message.address != device.phone!) {
        return;
      } else if (message.body!.contains(labelController.text)) {
        print(message.body);
        labelIsEdited.value = false;
        smsState.value = SmsState.complete;
        FocusManager.instance.primaryFocus?.unfocus();
        device.relays![index].label = labelController.text;
        updateLocalData(relays: device.relays, date: message.date ?? DateTime.now().millisecondsSinceEpoch);
        CustomSnackBar(status: SnackStatus.success, text: "نام خروجی با موفقیت ثبت شد");
        isLoading.value = false;
      }
    });
  }

  void setInput(int input) async {
    isLoading.value = true;
    String phone = device.phone ?? "";
    if (!kIsWeb) {
      String payload = "";

      if (inputType.value == InputType.disable) {
        payload = "i${input + 1}x";
      } else {
        payload = "i${input + 1}=${inputType.value == InputType.pump ? "p" : "s"}${selectedGate+1}";
      }
      if ((device.inputs?[input].value ?? "").isEmpty || (device.inputs?[input].value!) == payload.substring(3)) {
        CustomSnackBar(status: SnackStatus.warning, text: "تغییری ثبت نشد");
        return;
      }
      isLoading.value = await smsHelper.sendSms(phone, payload) ?? false;

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        // Handle message
        print(message.body);
        if (message.address != phone || message.body == null) {
          return;
        }
        if (message.address == phone && message.body!.contains("وصل شد")) {

         device.inputs?[input].value =  payload.substring(3);
         device.inputs?[input].out =  selectedGate+1;
         device.inputs?[input].type =  inputType.value.name;


          updateLocalData(
              inputs: device.inputs,
              date: message.date ?? DateTime.now().millisecondsSinceEpoch,
         );
        }


      });
    }
  }
}
