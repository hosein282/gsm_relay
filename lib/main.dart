import 'package:another_telephony/telephony.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' hide Response;
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/repo/local/local_source_application_impl.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:uuid/uuid.dart';
import 'data/constants/constants.dart';
import 'di/local_application_di.dart';
import 'utils/widgets/font_family.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

backgroundMessageHandler(SmsMessage message) async {
  //Handle background message
  // print(message);
}
  Rx<SmsState> smsState = SmsState.sent.obs;

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // if(!kIsWeb){
  //   await Firebase.initializeApp(
  //       options: const FirebaseOptions(
  //         apiKey: "AIzaSyB4jXQBnMZ2k9sRVxuSNpLgpcpExdFPdsU",
  //         appId: "1:846511678584:android:47c32a4b5372a2f84e798d",
  //         messagingSenderId: "846511678584",
  //         projectId: "relex-e5875",
  //         storageBucket:   "relex-e5875.firebasestorage.app",
  //       )
  //   );
  // }

  await GetStorage.init();


  final box = GetStorage();
  Get.put(box, tag: "application");

  LocalApplicationDI().initDI();

  SystemChrome.setSystemUIOverlayStyle(mySystemTheme);
  setupFirebase();
  // runApp(MyApp());

  final runnableApp = _buildRunnableApp(
    isWeb: kIsWeb,
    webAppWidth: 420.0,
    app:  MyApp(),
  );
  if(kIsWeb){
  usePathUrlStrategy();
  LocalRepositoryApplicationImpl localRepository =  Get.find(tag: 'application');
  await localRepository.wipe();
  }

  runApp(runnableApp);
}



Widget _buildRunnableApp({
  required bool isWeb,
  required double webAppWidth,
  required Widget app,
}) {
  if (!isWeb) {
    return app;
  }

  return Center(
    child: ClipRect(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: webAppWidth,
          minWidth: webAppWidth-80
        ),
        child: app,
      ),
    ),
  );
}

setupFirebase(){
  if(!kIsWeb){
    // late FirebaseMessaging _firebaseMessaging;
    // _firebaseMessaging = FirebaseMessaging.instance;

    // دریافت توکن دستگاه
    // _firebaseMessaging.getToken().then((token) {
    // if(kDebugMode)  print("Device Token: $token");
    // });

    // گوش دادن به نوتیفیکیشن‌ها
    // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    // if(kDebugMode)  print("Received message: ${message.notification?.title}");
    //   CustomSnackBar(status: SnackStatus.success,text:"${message.notification?.title}\n${message.notification?.body}");
    // });

    // مدیریت نوتیفیکیشن‌ها زمانی که اپلیکیشن در پس‌زمینه است
    // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //   // print("Message opened from background: ${message.notification?.title}");
    // });
  }

}
 var mySystemTheme= SystemUiOverlayStyle.light
    .copyWith(systemNavigationBarColor: white);

var uuid = const Uuid();

String clientId = uuid.v4();
// final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {

  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemStatusBarContrastEnforced: true,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
        statusBarColor: white, // transparent status bar
        systemNavigationBarDividerColor: navbar,
        systemNavigationBarColor: gradienr_1.withOpacity(0.3), // navigation bar color
        // statusBarIconBrightness: Brightness.light, // status bar icons' color
        // systemNavigationBarIconBrightness: Brightness.light, //navigation bar icons' color
        // statusBarBrightness: Brightness.dark
      ),
      child:new GetMaterialApp(
        title: 'VIIO',
        initialRoute: "/",

        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: MyFont.regular,primaryColor: white,scaffoldBackgroundColor: white),
        home: Splash() ,
      ),
    );
  }
}
