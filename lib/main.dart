import 'package:eghame/screens/home/home.dart';
import 'package:eghame/screens/splash/splash.dart';
import 'package:eghame/utils/routing/routes.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:get/get.dart' hide Response;
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pwa_install/pwa_install.dart';
import 'package:uuid/uuid.dart';

import 'data/constants/constants.dart';
import 'data/models/token/token.dart';
import 'data/repo/api/network_modules.dart';
import 'data/repo/remote/api_constants.dart';
import 'di/local_application_di.dart';
import 'utils/widgets/font_family.dart';



Future<void> main() async {

  final runnableApp = _buildRunnableApp(
    isWeb: kIsWeb,
    webAppWidth: 440.0,
    app: MyApp(),
  );
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(
  //     options: const FirebaseOptions(
  //   apiKey: "AIzaSyB4jXQBnMZ2k9sRVxuSNpLgpcpExdFPdsU",
  //   appId: "1:846511678584:android:47c32a4b5372a2f84e798d",
  //   messagingSenderId: "846511678584",
  //   projectId: "relex-e5875",
  //   storageBucket:   "relex-e5875.firebasestorage.app",
  // )
  // );

    await GetStorage.init();

  final box = GetStorage();
  Get.put(box, tag: "application");

  LocalApplicationDI().initDI();

  SystemChrome.setSystemUIOverlayStyle(mySystemTheme);
  setupFirebase();
  usePathUrlStrategy();
  PWAInstall().setup(installCallback: () {
    debugPrint('APP INSTALLED!');
  });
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
        constraints: BoxConstraints(maxWidth: webAppWidth, minWidth: webAppWidth - 80),
        child: app,
      ),
    ),
  );
}
setupFirebase(){
  // late FirebaseMessaging _firebaseMessaging;
  // _firebaseMessaging = FirebaseMessaging.instance;
  //
  // // دریافت توکن دستگاه
  // _firebaseMessaging.getToken().then((token) {
  //   print("Device Token: $token");
  // });
  //
  // // گوش دادن به نوتیفیکیشن‌ها
  // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //   print("Received message: ${message.notification?.title}");
  //   CustomSnackBar(status: SnackStatus.success,text:"${message.notification?.title}\n${message.notification?.body}");
  // });
  //
  // // مدیریت نوتیفیکیشن‌ها زمانی که اپلیکیشن در پس‌زمینه است
  // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
  //   // print("Message opened from background: ${message.notification?.title}");
  // });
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
      child: GetMaterialApp(
        title: 'اقامه غدیر',
        getPages: GetRoutes().getPages,
        // routes: GetRoutes().routes,
        initialRoute: "/",
        unknownRoute: GetPage(
          name: "/home",
          page: () {
            return Home();
          },
        ),

        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: MyFont.regular,primaryColor: white,scaffoldBackgroundColor: white,
        textTheme: ThemeData().textTheme.apply(fontFamily:  MyFont.regular),
          primaryTextTheme: ThemeData().primaryTextTheme.apply(fontFamily: MyFont.regular)
        ),

      ),
    );
  }
}
