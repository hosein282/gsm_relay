import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/convertSmsToJson.dart';
import 'package:gsm_relay/data/models/relay/scenario.dart';
import 'package:gsm_relay/data/models/relay/setting.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/data/repo/local/local_source_application_impl.dart';
import 'package:gsm_relay/data/repo/remote/remote_repository_impl.dart';
import 'package:gsm_relay/screens/home/home.dart';
import 'package:gsm_relay/screens/home/set_timer.dart';
import 'package:gsm_relay/screens/signin/singin_page.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:telephony/telephony.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/adc.dart';
import '../../data/models/relay/input.dart';
import '../../data/models/relay/profile.dart';
import '../../data/models/relay/relay.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/mqtt/mqtt.dart';
import '../../data/repo/mqtt/mqtt_listener.dart';
import '../../data/repo/remote/api_constants.dart';
import '../../data/repo/sms/sms_helper_impl.dart';
import '../../main.dart';
import '../../utils/widgets/dialog.dart';

class HomeViewModel extends GetxController with GetSingleTickerProviderStateMixin {
  List<Profile> profiles = [];
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
  Rx<Profile> device = Profile().obs;

  SmsHelperImpl smsHelper = Get.find(tag: "smsHelper");

  // PageController ioPageController = PageController(initialPage: 0,keepPage: false);
  PageController pageController = PageController(initialPage: 0);
  PageController startHPageController = PageController(viewportFraction: 0.15);
  PageController startMPageController = PageController(viewportFraction: 0.15);
  PageController endHPageController = PageController(viewportFraction: 0.15);
  PageController endMPageController = PageController(viewportFraction: 0.15);
  PageController perHPageController = PageController(viewportFraction: 0.15);
  PageController cycleMPageController = PageController(viewportFraction: 0.15);
  PageController tempPageController = PageController(viewportFraction: 0.15, initialPage: 40);

  TabController? tabBarController;
  TextEditingController deviceNameController = TextEditingController();
  TextEditingController labelController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController scenarioThresholdController = TextEditingController(text: "0.0");
  RxBool labelIsEdited = false.obs;

  Timer? _debounce;

  RxInt ioPage = 0.obs;
  RxBool useInternet = true.obs;
  RxBool isLoading = false.obs;
  bool showPhones = false;
  List inputTypes = [
    "disable",
    "security",
    "pump",
  ];

  List<Map<String, dynamic>> connectionType = [
    {'key': 'internet', 'label': 'اینترنت', 'icon': Icons.wifi},
    {'key': 'sms', 'label': 'پیامک', 'icon': Icons.sms_outlined}
  ];
  Codec<String, String> stringToBase64 = utf8.fuse(base64);

  String selectedGate = '';
  RxMap<String, dynamic> inputVariable = <String, dynamic>{}.obs;
  RxMap<String, dynamic> outputVariable = <String, dynamic>{}.obs;
  Rx<Conditions> condition = Conditions.gte.obs;
  Rx<InputType> inputType = InputType.high.obs;
  Rx<OutputType> outputType = OutputType.latch.obs;
  Rx<TimerType> timerType = TimerType.temp.obs;
  Rx<TempType> tempType = TempType.fan.obs;
  Rx<TempSensor> tempSensor = TempSensor.a.obs;
  RxList<int> days = [-1, -1, -1, -1, -1, -1, -1].obs;

  // WidgetStatesController widgetStatesController =  WidgetStatesController();

  // Duration startDuration = Duration();
  RxInt selectedPage = 2.obs;
  RxInt selectedName = 0.obs;

  // Duration endDuration = Duration();
  // Duration perDuration = Duration();
  RxString description = "".obs;

  RxInt startH = 0.obs;
  RxInt startM = 0.obs;
  RxInt endH = 0.obs;
  RxInt endM = 0.obs;
  RxInt perH = 0.obs;
  RxInt cycleM = 0.obs;
  RxInt temp = 0.obs;

  RxInt turnsLoading = 0.obs;
  var mqtt;
  User? user;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    tabBarController = TabController(length: 3, vsync: this);
  }

  @override
  onReady() {
    super.onReady();
    user = localRepository.getUser();

    mqtt = MqttHelper('sub>${device.value.mac}', onMessage);

    deviceNameController.value = TextEditingValue(text: (device.value.label ?? "").isEmpty ? "کلید هوشمند" : (device.value.label ?? ""));
  }

  @override
  onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  clearForm() {
    startH.value = 0;
    startM.value = 0;
    endH.value = 0;
    endM.value = 0;
    perH.value = 0;
    cycleM.value = 0;
  }

  onMessage(List<MqttReceivedMessage<MqttMessage?>>? c) {
    final recMess = c![0].payload as MqttPublishMessage;
    final pt = MqttPublishPayload.bytesToStringAsString(recMess.payload.message);

    print('EXAMPLE::Change notification:: topic is <${c[0].topic}>, payload is <-- $pt -->');
    final data = jsonDecode(utf8.decode(recMess.payload.message));
    print(data);
    switch (data['event']) {
      case 'state':

        if (data['connected'] != null && (device.value.connected??0) < data['connected']) {
          if (data['status'] != null) {
            device.value.status = data['status'];
          }
          device.value.connected = data['connected'];
        }
        else {
          device.value.status = "ONLINE";
          device.value.connected = DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;

        }
        device.refresh();
        updateLocalData(date: DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond, newDevice: device.value);
        update();
        break;
      case 'feedback':
        if (data['update'] != null) {
          CustomSnackBar(status: SnackStatus.success, text: "آخرین نسخه برنامه روی دستگاه شما نصب است");
          break;
        }
        if (data['oSt'] != null) {
          var states = splitStringByTwoChars(data['oSt'] as String);
          device.value.relays!.forEachIndexed((index, d) {
            d.state = states[index][1] == "1";
            d.action = states[index][0];
            d.isLoading = false;
          });
        }
        if (data['iSt'] != null) {
          var states = (data['iSt'] as String).split('');
          device.value.inputs?.forEachIndexed((index, d) {
            d.state = states[index] == "1";
          });
        }
        if (data["pwm"] != null) {
          var pwm = (data['pwm'] as String).split(',');
          device.value.pwm!.forEachIndexed((index, d) {
            d.value = int.tryParse(pwm[index]);
            d.isLoading = false;
          });
        }
        if (data['temps'] != null) {
          List timers = data['temps'].runtimeType == List ? data['temps'] : data['temps'].split(',');
          timers.forEachIndexed((i, t) {
            if (t != "-") device.value.temps?[i] = (t.runtimeType == double || t.runtimeType == int) ? t : double.tryParse(t) ?? 0.0;
          });
        }
        if (data['tims'] != null) {
          List timers = data['tims'].split(',');
          timers.forEachIndexed((i, t) {
            device.value.relays?[i].timer = RelayTimer(timer: t);
          });
        }
        if (data['progs'] != null) {
          List progs = data['progs'].split(',');
          device.value.scenario = [];
          progs.forEachIndexed((i, t) {
            if (t != "-") device.value.scenario?.add(Scenario(value: t.replaceAll('-', '')));
          });
        }
        if (data['ain'] != null) {
          print(data['ain']);
          List states = (data['ain']);
          states.forEachIndexed((i, e) {
            device.value.analog?[i] = ADC(voltage: states[i].runtimeType == int ? states[i] : int.tryParse(states[i]));
          });
        }

        if (data["admins"] != null) {
          print(data["admins"]);
          device.value.setting = Setting(admins: data['admins'].split(','));
        }
        update();
        device.refresh();
        updateLocalData(date: DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond, newDevice: device.value);
        break;
      case 'report':
        //{"operator":"","signal":"","temperature":-127,"mac":"D8:13:2A:7F:A2:29","event":"report","lastupdate":0,"settingList":"10110","outStates":"01110000","inStates":"01100000"} -->
        if (data['signal'] != null) device.value.signal = int.tryParse(data['signal'] ?? '0') ?? 1;

        if (data['operator'] != null) device.value.operator = data['operator'];
        if (data['connected'] != null) device.value.connected = data['connected'];
        if (data['status'] != null) {
          device.value.status = data['status'];
        } else {
          device.value.status = "ONLINE";
        }
        if (data['outStates'] != null) {
          List states = splitStringByTwoChars(data['outStates'] as String);
          List labels = (device.value.o_labels ?? "").split(',');
          labels = [...labels, ...List.filled(states.length - labels.length, "")];
          device.value.relays?.forEachIndexed((i, e) {
            e.state = states[i][1] == '1';
            e.action = states[i][0];
            e.label = labels[i] ?? "";
          });
        }
        if (data['temps'] != null) {
          List timers = data['temps'].split(',');
          timers.forEachIndexed((i, t) {
            if (t != "-") device.value.temps?[i] = (t.runtimeType == double || t.runtimeType == int) ? t : double.tryParse(t) ?? 0.0;
          });
        }
        if (data['timers'] != null) {
          List timers = data['timers'].split(',');
          timers.forEachIndexed((i, t) {
            device.value.relays?[i].timer = RelayTimer(timer: t);
          });
        }
        if (data['programs'] != null) {
          List progs = data['programs'].split(',');
          device.value.scenario = [];
          progs.forEachIndexed((i, t) {
            device.value.scenario?.add(Scenario(value: t.replaceAll('-', '')));
          });
        }
        if (data['inStates'] != null) {
          List states = data['inStates'].split('');
          device.value.inputs?.forEachIndexed((i, e) {
            e.state = states[i] == "1";
          });
        }
        if (data['analog'] != null) {
          print(data['analog']);
          List states = (data['analog'].toString()).split(',');
          List labels = data['a_labels'] != null ? (data['a_labels'] as String).split(',') : [];

          labels = [...labels, ...List.filled((device.value.analog?.length ?? 0) - labels.length, "")];
          states.forEachIndexed((i, e) {
            device.value.analog?[i] = ADC(voltage: int.tryParse(states[i]), label: device.value.analog?[i].label ?? labels[i]);
          });
        }
        turnsLoading.value += 3;
        // widgetStatesController.update(WidgetState.hovered, true);

        device.refresh();
        updateLocalData(date: DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond, newDevice: device.value);

        break;
      case 'status':
        // var item = Profile.fromJson(data);
        if (data['outStates'] != null) {
          List states = splitStringByTwoChars(data['outStates'] as String);
          device.value.relays?.forEachIndexed((i, e) {
            e.state = states[i][1] == '1';
            e.action = states[i][0] ;

          });
        }

        if (data['timers'] != null) {
          List timers = data['timers'].split(',');
          timers.forEachIndexed((i, t) {
            device.value.relays?[i].timer = RelayTimer(timer: t);
          });
        }
        if (data['programs'] != null) {
          List progs = data['programs'].split(',');
          device.value.scenario = [];
          progs.forEachIndexed((i, t) {
            if (t != "-") device.value.scenario?.add(Scenario(value: t));
          });
        }
        if (data['inStates'] != null) {
          List states = data['inStates'].split('');
          device.value.inputs?.forEachIndexed((i, e) {
            e.state = states[i] == "1";
          });
        }
        if (data['status'] != null) {
          device.value.status = data['status'];
        } else {
          device.value.status = "ONLINE";
        }

          device.value.status = "ONLINE";


        device.value.model = data['model'];
        device.value.label = data['label'];
        device.value.connected = data['connected'];
        device.value.settingList = data['settingList'];
        device.value.lastUpdate = DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;
        device.refresh();

        updateLocalData(
          date: DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
          newDevice: device.value,
        );
        // device.value = item;
        CustomSnackBar(status: SnackStatus.success, text: "اطلاعات بروزرسانی شد");

        // print('item :> ${data['label']}');

        break;
      case "label":
        if (data['i_labels'] != null) {
          device.value.i_labels = data['i_labels'];
          List labels = data['i_labels'].split(',');
          device.value.inputs?.forEachIndexed((i, e) {
            e.label = labels[i] ?? "";
          });
        }
        if (data['a_labels'] != null) {
          device.value.a_labels = data['a_labels'];

          List labels = data['a_labels'].split(',');
          device.value.analog?.forEachIndexed((i, e) {
            e.label = labels[i] ?? "";
          });
        }
        if (data['o_labels'] != null) {
          device.value.o_labels = data['o_labels'];
          List labels = data['o_labels'].split(',');
          labels = [...labels, ...List.filled((device.value.relays?.length??0) - labels.length, "")];

          device.value.relays?.forEachIndexed((i, e) {
            e.label = labels[i] ?? "";
          });
        }
        device.refresh();
        break;
    }
  }

  void toggleActionTypeRelay(int index) {
    int t = int.tryParse(device.value.relays![index].action ?? "0") ?? 0;
    if (t >= 2) {
      t = 0;
    } else {
      t += 1;
    }
    print(t);
    device.value.relays![index].action = "$t";
    update();
  }

  void toggleRelay(int index) async {
    Relay relay = device.value.relays![index];
    device.value.relays![index].isLoading = true;
    device.refresh();

    print(relay.state);

    if (useInternet.value) {
      if (device.value.status != "ONLINE") {
        CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
        device.value.relays![index].isLoading = false;
        device.refresh();
        return;
      }
      bool s = !relay.state!;
      updateRelayInternet(event: MqttEvent.io, state: s, gpio: index);
    } else {
      if (device.value.phone == null) {
        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
        device.value.relays![index].isLoading = false;
        device.refresh();

        return;
      }
      smsHelper.sendSms(device.value.phone!, relay.state! ? "R${index + 1}off" : "R${index + 1}on");

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        print("complete state: ${smsState.value}");
        // Handle message
        print(message.body);
        if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) !=
            device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length)) {
          device.value.relays![index].isLoading = false;
          device.refresh();
          return;
        } else if (!relay.state! && message.body!.contains("روشن")) {
          if (message.body!.contains("\n")) {
            List states = message.body!.substring(message.body!.indexOf("\n") + 1).split('');
            device.value.relays?.forEachIndexed((i, e) {
              e.state = states[i] == '1';
            });
          }
          device.value.relays![index].state = true;
          update();
        } else if (relay.state! && message.body!.contains("خاموش")) {
          if (message.body!.contains("\n")) {
            List states = message.body!.substring(message.body!.indexOf("\n") + 1).split('');
            device.value.relays?.forEachIndexed((i, e) {
              e.state = states[i] == '1';
            });
          }
          device.value.relays![index].state = false;
          update();
        }

        updateLocalData(
            relays: device.value.relays,
            inputs: device.value.inputs,
            date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond);
        device.value.relays![index].isLoading = false;
      });
    }
  }

  updateRelayInternet(
      {required MqttEvent event,
      Map<String, String>? label,
      bool? state,
      String? timer,
      String? program,
      int? pwm,
      int? gpio,
      Function? callback,
      int? index}) async {
    Future.delayed(const Duration(seconds: 15), () {
      if (gpio != null) {
        if (program != null && device.value.scenario != null && device.value.scenario!.isNotEmpty && device.value.scenario?[gpio] != null && device.value.scenario![gpio].isLoading) {
          device.value.scenario?[gpio].isLoading = false;
          device.refresh();
          CustomSnackBar(status: SnackStatus.error, text: "ارتباط با دستگاه برقرار نشد");
        } else if (pwm != null && (device.value.pwm?[gpio].isLoading ?? false)) {
          device.value.pwm?[gpio].isLoading = false;
          device.refresh();
          CustomSnackBar(status: SnackStatus.error, text: "ارتباط با دستگاه برقرار نشد");
        } else if (device.value.relays![gpio].isLoading) {
          device.value.relays![gpio].isLoading = false;
          device.refresh();
          CustomSnackBar(status: SnackStatus.error, text: "ارتباط با دستگاه برقرار نشد");
        }
      }
    });
    String? key = "";
    int MAX_SCENARIOS_COUNT = 6;
    if (program != null) {
      // if scenario to create
      if (program.isNotEmpty) {
      }
      // if scenario to remove
      else {
        key = device.value.scenario?[gpio ?? 0].key;
      }
    }
    Map<String, dynamic> data = {
      'mac': device.value.mac,
      'event': event.name,
    };

    print(key);
    switch (event) {
      case MqttEvent.io:
        data["state"] = state;
        data["out"] = gpio;
        if(device.value.relays?[gpio!].action == "1"){
        data["time"] = device.value.relays?[gpio!].actionTime;
        }
        data["type"] = device.value.relays?[gpio!].action;
        break;
      case MqttEvent.report:
        // TODO: Handle this case.
        break;
      case MqttEvent.label:
        data = {...data, ...label ?? {}};
        break;
      case MqttEvent.timer:
        data["timer"] = timer;
        data["out"] = gpio;

        break;
      case MqttEvent.scn:
        data["value"] = program;
        if (program != null) {
          data["key"] = "${key}";
        }
        break;
      case MqttEvent.pwm:
        data["percent"] = pwm;
        break;
      case MqttEvent.rfReg:
        // TODO: Handle this case.
        break;
      case MqttEvent.admins:
        if (index != null) data["index"] = index;
        if (program != null) data["phone"] = program;
        break;
    }

    print(jsonEncode(data));

    String encoded = stringToBase64.encode(jsonEncode(data)); // dXNlcm5hbWU6cGFzc3dvcmQ=
    print(encoded);

    int ret = await mqtt.publishMqtt('action_server', encoded);
    if (ret == 0) {
      await mqtt.publishMqtt('action_server', encoded);
    }
    if (callback != null) {
      callback();
    }
    print("ret $ret");
  }

  updateDevice() {
    if (useInternet.value) {
      // if (device.value.status != "ONLINE") {
      //   CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
      //
      //   return;
      // }
      updateDeviceInternet();
    } else {
      if (device.value.phone == null) {
        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
        return;
      }
      syncDeviceBySMS();
    }
  }

  updateDeviceInternet() {
    Map<String, dynamic> data = {
      'mac': device.value.mac,
      'event': 'status',
    };

    String encoded = stringToBase64.encode(jsonEncode(data)); // dXNlcm5hbWU6cGFzc3dvcmQ=

    print(jsonEncode(data));
    mqtt.publishMqtt('action_server', encoded);
  }

  requestDeviceOTA() {
    Map<String, dynamic> data = {
      'mac': device.value.mac,
      'event': 'update',
      'version': int.tryParse(otaUrl.substring(otaUrl.indexOf('tev') + 3, otaUrl.indexOf('.bin'))),
      'url': otaUrl
    };

    String encoded = stringToBase64.encode(jsonEncode(data)); // dXNlcm5hbWU6cGFzc3dvcmQ=

    print(jsonEncode(data));
    mqtt.publishMqtt('action_server', encoded);
  }

  // updateRelayInternet(Relay relay, int gpio) async {
  //   var data = {'mac': device.value.mac, "out": gpio, "state": relay.state, 'event' : MqttEvent.io.name};
  //   mqtt.publishMqtt('action_server', jsonEncode(data).toString());
  // }

  setTimer(int index) {
    RelayTimer timer = RelayTimer(timer: "");
    // if (device.value.relays![index].timer != null) {
      timer = RelayTimer(timer:device.value.relays![index].timer?.timer??"");
    // } else {
      // return;
    // }

    Get.to(() => SetTimer(
          selectedRelay: index, viewModel: this,
        ));

    // label
    labelController.text = device.value.relays![index].label ?? "";

    if (device.value.label != null && device.value.label!.contains("06")) {
      deviceNameController.text = device.value.label!.convertHexUnicodeToString();
    } else {
      deviceNameController.text = device.value.label ?? "";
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
    } else if (timer.type == TimerType.interval) {
      pageController = PageController(initialPage: 1);
    } else if (timer.type == TimerType.temp) {
      pageController = PageController(initialPage: 0);
    } else if (timer.type == TimerType.cyclic) {
      pageController = PageController(initialPage: 3);
    } else {
      pageController = PageController(initialPage: 4);
    }

    //set hour & min
    startH.value = (timer.startH ?? 0) ;
    startM.value = (timer.startM ?? 0) ;
    endH.value = (timer.endH ?? 0) ;
    endM.value = (timer.endM ?? 0) ;
print(timer.startH);
    startHPageController = PageController(viewportFraction: 0.15, initialPage: startH.value );
    startMPageController = PageController(viewportFraction: 0.15, initialPage: startM.value );
    endHPageController = PageController(viewportFraction: 0.15, initialPage: endH.value );
    endMPageController = PageController(viewportFraction: 0.15, initialPage: endM.value );
    perHPageController = PageController(viewportFraction: 0.15, initialPage: perHours.indexOf(timer.perH?? 0) );
    cycleMPageController = PageController(viewportFraction: 0.15, initialPage: timer.cycleM ?? 1);
    tempPageController = PageController(viewportFraction: 0.15, initialPage: timer.temperature ?? 39);

    // startDuration = Duration(hours: timer.startH ?? 0, minutes: timer.startM ?? 0);
    // endDuration = Duration(hours: timer.endH ?? 0, minutes: timer.endM ?? 0);
    // perDuration = Duration(
    //   hours: timer.perH ?? 0,
    // );
  }

  setType(TimerType t) async {
    timerType.value = t;
    startH.value = 1;
    startH.value = 1;
    endH.value = 1;
    endM.value = 1;
    perH.value = 1;
    cycleM.value = 1;
    await Future.delayed(Duration(milliseconds: 200));
    if (t == TimerType.interval) {
    } else {}
    if (pageController.hasClients) {
      pageController.jumpToPage(t == TimerType.startStop
          ? 2
          : t == TimerType.interval
              ? 1
              : t == TimerType.cyclic
                  ? 3
                  : t == TimerType.disable
                      ? 4
                      : 0);
    }
  }

  setInputType(InputType type) {
    inputType.value = type;
  }

  setTempType(TempType type) {
    tempType.value = type;
  }

  setTempSensor(TempSensor type) {
    tempSensor.value = type;
  }

  setOutputType(int i, int selectedRelay) {
    selectedName.value = i;
    device.value.relays![selectedRelay].type = type[i]["name"];
    updateLocalData(date: device.value.lastUpdate ?? 0, relays: device.value.relays);
  }

  setOutputActionType(int i, int selectedRelay) {
    device.value.relays![selectedRelay].action = i.toString();
    updateLocalData(date: device.value.lastUpdate ?? 0, relays: device.value.relays);
  }
  setActionTime(int i, int selectedRelay) {
    device.value.relays![selectedRelay].actionTime = actionTimes[i];
    updateLocalData(date: device.value.lastUpdate ?? 0, relays: device.value.relays);
  }

  updateDays(int index) {
    if (days[index] == -1) {
      days[index] = index;
    } else {
      days[index] = -1;
    }
  }

  String getOperatorName() {
    switch (device.value.operator) {
      case 'irancell':
        return 'Irancell';
      case 'mci':
        return 'IR-MCI';
      case '':
        return '';
      default:
        return '';
    }
  }

  saveTimer(int index) {
    String timer = "";
    // set Days
    String day = "";
    if (timerType.value == TimerType.interval || timerType.value == TimerType.startStop) {
      if (days.every((e) => e == -1) && timerType.value != TimerType.disable) {
        CustomSnackBar(status: SnackStatus.error, text: "حداقل یک روز از هفته را انتخاب نمایید");
        return;
      }
    }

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
      timer = "$day$time";

      if (startH >= endH && startM >= endM) {
        CustomSnackBar(status: SnackStatus.error, text: "ساعت پایان نباید از ساعت آغاز زودتر باشد");
        return;
      }
    } else if (timerType.value == TimerType.interval) {
      startH = this.startH.value;
      startM = this.startM.value + 1;

      perH = this.perH.value * 2;

      time += "${perH < 10 ? "0$perH" : perH}/${startH < 10 ? "0$startH" : startH}:${startM < 10 ? "0$startM" : startM}";
      timer = "$day$time";
    } else if (timerType.value == TimerType.temp) {
      time = "${tempType.value == TempType.fan ? "c" : "h"}${tempSensor.value.name}${temp.value - 38}";
      timer = "$day$time";
    } else if (timerType.value == TimerType.cyclic) {
      time = "t${cycleM.value + 1}";
      timer = "$day$time";
    } else {
      timer = "";
    }
    print("d====${day}");
    print("t=====${time}");
    print("=====${timer}");

    if (device.value.relays![index].timer?.timer != timer) {
      if (timerType.value == TimerType.temp || timerType.value == TimerType.cyclic) {
        submitTimer("${time}", index);
      } else {
        submitTimer(timer, index);
      }
    } else {
      Get.back();
    }
  }

  Future<void> submitTimer(String timer, int index) async {
    if (useInternet.value) {
      if (device.value.status != "ONLINE") {
        CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
        return;
      }
      updateRelayInternet(
          event: MqttEvent.timer,
          gpio: index,
          timer: timer,
          callback: () {
            print('calllllllbacl');
            Get.back();
            CustomSnackBar(status: SnackStatus.success, text: "تایمر با موفقیت ثبت شد");
          });
    } else {
      if (device.value.phone == null) {
        device.value.relays![index].isLoading = false;

        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
        return;
      }
      bool? res = await smsHelper.sendSms(device.value.phone!, "t${index + 1}=$timer");
      print(res);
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
        if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) !=
            device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length)) {
          return;
        } else if (message.body!.contains("فعال شد")) {
          print(message.body);

          device.value.relays![index].timer = RelayTimer(timer: timer);
          updateLocalData(relays: device.value.relays, date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond);
          CustomSnackBar(status: SnackStatus.success, text: "تایمر با موفقیت ثبت شد");
          isLoading.value = false;
          Get.to(Home(
            device: device.value,
            profiles: profiles,
          ));
        }
      });
    }
  }

  syncDeviceBySMS() async {
    isLoading.value = true;
    String phone = device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length) ?? "";
    if (!kIsWeb) {
      isLoading.value = await smsHelper.sendSms(phone, "P") ?? false;

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        // Handle message
        print(message.body);
        if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) != phone || message.body == null) {
          return;
        }
        if (message.address == phone && message.body!.contains("ثبت شد")) {
          // telephony.sendSms(
          //     to: phone,
          //     message: "r"
          // );
        } else {
          device.value = convertToJson(message.body ?? "");
          updateLocalData(
              relays: device.value.relays,
              inputs: device.value.inputs,
              setting: device.value.setting,
              date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
              temps: device.value.temps,
              signal: device.value.signal,
              operator: device.value.operator);
        }
      });
    }
  }

  updateLocalData(
      {String? name,
      List<Relay>? relays,
      Setting? setting,
      List<Input>? inputs,
      List<Scenario>? scenarios,
      List<ADC>? analogs,
      required int date,
      String? operator,
      int? signal,
      List<num>? temps,
      Profile? newDevice}) {
    var deviceNew = newDevice ??
        Profile(
            label: name ?? device.value.label,
            phone: device.value.phone ?? device.value.phone,
            relays: relays ?? device.value.relays,
            lastUpdate: date,
            setting: setting ?? device.value.setting,
            operator: operator ?? device.value.operator,
            signal: signal ?? device.value.signal,
            temps: temps ?? device.value.temps,
            scenario: scenarios ?? device.value.scenario,
            mac: device.value.mac,
            connected: device.value.connected,
            model: device.value.model,
            outStates: device.value.outStates,
            inStates: device.value.inStates,
            inputs: device.value.inputs ?? device.value.inputs,
            analog: device.value.analog);
    device.value = deviceNew;
    update();
    localRepository.saveDeviceData(deviceNew,user!.id!);
  }

  editDeviceLabel(BuildContext context) {
    device.value.label = deviceNameController.text;
    updateLocalData(name: deviceNameController.text, date: device.value.lastUpdate ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond);
    update();
    Navigator.pop(context);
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
    String formattedString = "";
    bool isPersian = persianReg.hasMatch(labelController.text);
    if (isPersian) {
      formattedString = labelController.text.runes.map((int codePoint) => codePoint.toRadixString(16).padLeft(4, '0')).join();
      print(formattedString);
      message += formattedString;
    } else {
      message += labelController.text;
    }

    if (useInternet.value) {
      if (device.value.status != "ONLINE") {
        CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
        return;
      }
      updateRelayInternet(event: MqttEvent.label, label: {'o_labels': labelController.text}, gpio: index,callback: (){
        Get.back();
      });
    } else {
      if (device.value.phone == null) {
        device.value.relays![index].isLoading = false;

        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
        return;
      }
      smsHelper.sendSms(device.value.phone!, message);
      isLoading.value = true;

      Future.delayed(const Duration(seconds: 85), () {
        if (smsState.value != SmsState.complete) {
          CustomSnackBar(status: SnackStatus.error, text: "پاسخی از دستگاه دریافت نشد، لطفاٌ از شارژ بودن سیم کارت دستگاه مطمین شوید");
          return isLoading.value = false;
        }
      });
      smsHelper.listenIncomingSms((SmsMessage message) {
        // Handle message
        if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) !=
            device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length)) {
          return;
        } else if (message.body!.contains(labelController.text)) {
          print(message.body);
          labelIsEdited.value = false;
          smsState.value = SmsState.complete;
          FocusManager.instance.primaryFocus?.unfocus();
          device.value.relays![index].label = labelController.text;
          updateLocalData(relays: device.value.relays, date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond);
          CustomSnackBar(status: SnackStatus.success, text: "نام خروجی با موفقیت ثبت شد");
          isLoading.value = false;
        }
      });
    }
  }

  void removeScenario(int index) async {
    isLoading.value = true;
    device.value.scenario?[index].isLoading = true;
    device.refresh();
    String phone = device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length) ?? "";
    String payload = "";
    if (useInternet.value) {
      if (device.value.status != "ONLINE") {
        CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
        device.value.scenario![index].isLoading = false;
        device.refresh();
        return;
      }
      updateRelayInternet(
          event: MqttEvent.scn,
          program: payload,
          gpio: index,
          callback: () {
            CustomSnackBar(status: SnackStatus.success, text: "درخواست ارسال شد");
          });
      return;
    } else {
      if (device.value.phone == null) {
        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
        return;
      }
    }
    isLoading.value = await smsHelper.sendSms(phone, payload) ?? false;

    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;

      // Handle message
      print(message.body);
      if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) != phone || message.body == null) {
        return;
      }
      if (message.address == phone && message.body!.contains("وصل شد")) {
        updateLocalData(
          inputs: device.value.inputs,
          relays: device.value.relays,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      }
    });
  }

  void setScenario(int scenarioIndex) async {
    isLoading.value = true;

    String phone = device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length) ?? "";
    if (!kIsWeb) {
      String payload = "";
      if (inputVariable['type'] == null) {
        CustomSnackBar(status: SnackStatus.warning, text: "ورودی را انتخاب کنید");
        return;
      }
      if (inputVariable['index'] == null) {
        CustomSnackBar(status: SnackStatus.warning, text: "ورودی را انتخاب کنید");

        return;
      }
      // if (condition.value == Conditions.empty) {
      //   CustomSnackBar(status: SnackStatus.warning, text: "شرط ورودی را انتخاب کنید");
      //
      //   return;
      // }
      if (inputVariable['threshold'] == null) {
        CustomSnackBar(status: SnackStatus.warning, text: "آستانه شرط را وارد کنید");

        return;
      }
      if (outputVariable['index'] == null) {
        CustomSnackBar(status: SnackStatus.warning, text: "خروجی را انتخاب کنید");

        return;
      }
      if (outputVariable['value'] == null) {
        CustomSnackBar(status: SnackStatus.warning, text: "مقدار خروجی را انتخاب کنید");

        return;
      }
      print(inputVariable['threshold']);
      // ap0,>,30,1,85
      payload = "${inputVariable['type'][0]}${outputVariable['type'][0]=='o' ? 'r' : 'p'}${inputVariable['index']}:";

      payload +=
          "${inputVariable['type'] == ConditionType.output.name ?
          inputType.value == InputType.high? "==" : "!=" :
           inputVariable['type'] == ConditionType.digital.name ? ("=="): (condition.value == Conditions.lte ? "<" : condition.value == Conditions.gte ? ">" : "==")}:";
      payload +=
          "${inputVariable['type'] == ConditionType.analog.name ? (inputVariable['threshold']) : inputVariable['type'] == ConditionType.temp.name ? inputVariable['threshold'] : (inputVariable['threshold']).toInt()}:";
      payload += "${outputVariable['index']}:";
      payload += "${outputVariable['type'] == 'pwm' ? int.tryParse(outputVariable['value']) : outputVariable['value'] ?? "0"}:";
      payload += outputType.value == OutputType.instant
          ? "3"
          : outputType.value == OutputType.delay
          ? "1"
          : "0";

      print('p=>>>>>>>>>>>>>>');
      print(payload);
      if (device.value.scenario?.any((e) => e.value == payload) ?? false) {
        CustomSnackBar(status: SnackStatus.error, text: "این سناریو تکرای است");
        isLoading.value = false;

        return;
      }
      if (useInternet.value) {
        if (device.value.status != "ONLINE") {
          CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
          isLoading.value = false;
          return;
        }
        updateRelayInternet(
            event: MqttEvent.scn,
            program: payload,
            gpio: scenarioIndex,
            callback: () {
              Get.back();
              CustomSnackBar(status: SnackStatus.success, text: "درخواست ارسال شد");
            });
        return;
      } else {
        if (device.value.phone == null) {
          CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
          return;
        }
      }
      isLoading.value = await smsHelper.sendSms(phone, payload) ?? false;

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        // Handle message
        print(message.body);
        if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) != phone || message.body == null) {
          return;
        }
        if (message.address == phone && message.body!.contains("وصل شد")) {
          // device.value.inputs?[scenarioIndex].value = payload.substring(3);
          // device.value.inputs?[scenarioIndex].out = int.tryParse(selectedGate) ?? 0 + 1;
          // device.value.relays?[int.tryParse(selectedGate) ?? 0 + 1].timer = RelayTimer(timer: '');
          //
          // device.value.inputs?[scenarioIndex].type = inputType.value.name;

          updateLocalData(
            inputs: device.value.inputs,
            relays: device.value.relays,
            date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
          );
        }
      });
    }
  }

  toggleCall() async {
    String phone = device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length) ?? "";

    await smsHelper.sendSms(phone, (device.value.setting?.callOnAlert ?? true) ? "calloff" : "callon");

    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;

      // Handle message
      print(message.body);
      if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) != phone || message.body == null) {
        return;
      }
      if (message.address == phone && message.body!.contains("تماس تلفنی غیرفعال")) {
        device.value.setting?.callOnAlert = false;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      } else if (message.address == phone && message.body!.contains("تماس تلفنی فعال")) {
        device.value.setting?.callOnAlert = true;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch,
        );
      }
    });
  }

  logOut() async {
    CustomDialog(
            title: 'خروج از حساب',
            subTitle: 'آیا از حساب کاربری خارج می شوید',
            proceedCallBack: () {
              Get.offAll(SignInPage());
            },
            cancelCallBack: () => Get.back(),
            cText: 'انصراف')
        .onWillPop();
  }

  toggleSecurity() async {
    String phone = device.value.phone!.substring(device.value.phone!.length - 10, device.value.phone!.length) ?? "";

    await smsHelper.sendSms(phone, (device.value.setting?.callOnAlert ?? true) ? "soff" : "son");

    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;

      // Handle message
      print(message.body);
      if (message.address != phone || message.body == null) {
        return;
      }
      if (message.address?.substring((message.address?.length ?? 0) - 10, (message.address?.length ?? 0)) == phone &&
          message.body!.contains("سیستم امنیتی خاموش")) {
        device.value.setting?.securityMode = false;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      } else if (message.address == phone && message.body!.contains("سیستم امنیتی فعال")) {
        device.value.setting?.securityMode = true;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      }
    });
  }

  toggleNotifyDeviceOn() async {
    String phone = device.value.phone ?? "";

    await smsHelper.sendSms(phone, (device.value.setting?.notifySwitchOn ?? true) ? "noff" : "non");

    smsHelper.listenIncomingSms((SmsMessage message) {
      smsState.value = SmsState.complete;

      // Handle message
      print(message.body);
      if (message.address != phone || message.body == null) {
        return;
      }
      if (message.address == phone && message.body!.contains("اعلام روشن شدن دستگاه، خاموش")) {
        device.value.setting?.notifySwitchOn = false;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      } else if (message.address == phone && message.body!.contains("اعلام روشن شدن دستگاه، فعال")) {
        device.value.setting?.notifySwitchOn = true;
        updateLocalData(
          setting: device.value.setting,
          date: message.date ?? DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond,
        );
      }
    });
  }

  setPwm(int index, double pwm) {
    device.value.pwm?[index].value = pwm.toInt();
    device.value.pwm?[index].isLoading = true;

    // اگر تایمر فعال باشد، آن را لغو کن
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    // شروع یک تایمر جدید
    _debounce = Timer(const Duration(milliseconds: 800), () {
      // این تابع فقط پس از 500 میلی‌ثانیه عدم تغییر اجرا می‌شود
      if (useInternet.value) {
        if (device.value.status != "ONLINE") {
          CustomSnackBar(status: SnackStatus.error, text: "اینترنت دستگاه متصل نیست");
          device.value.relays![index].isLoading = false;
          device.refresh();
          return;
        }
        updateRelayInternet(event: MqttEvent.pwm, pwm: pwm.toInt(), gpio: index, callback: () {});
        device.refresh();
        return;
      } else {
        if (device.value.phone == null) {
          CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
          return;
        }
      }
    });
  }

  addRemote() {
    updateRelayInternet(callback: () {}, event: MqttEvent.rfReg);
  }

  getAdminsPhones({int? index, String? phone}) {
    if (index != null) {
      updateRelayInternet(callback: () {}, event: MqttEvent.admins, index: index, program: phone);

      update();

      return;
    }
    showPhones = !showPhones;
    if (showPhones) {
      updateRelayInternet(callback: () {}, event: MqttEvent.admins);
    }

    update();
  }
}
