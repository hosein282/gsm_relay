
import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/screens/home/home.dart';
import 'package:eghame/screens/signin/forget_password.dart';
import 'package:eghame/screens/signin/singin_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../screens/home/base.dart';
import '../../screens/splash/splash.dart';

class GetRoutes {
  List<GetPage> getPages = [
    GetPage(
      name: "/",
      page: () {
        return Splash();
      },
    ),
    GetPage(
      name: "/home",
      page: () {
        return Home();
      },
    ),
    GetPage(
      name: "/forgot_password",
      page: () {
        return ForgetPassword();
      },
    ),


    GetPage(
      name: "/register",
      page: () {

        return SignInPage();
      },

    )
    ,
    GetPage(
      name: "/login",
      page: () {

        return SignInPage();
      },

    )
  ];

  unknownRoute() => GetPage(
        name: "/home",
        page: () {
          return Home();
        },
      );
}

// final GoRouter router = GoRouter(
//   initialLocation: "/",
//   routes: [
//     GoRoute(
//       path: '/',
//       builder: (context, state) => SplashScreen(),
//     ),
//     GoRoute(
//       path: '/verify',
//       builder: (context, state) {
//         final ref = state.uri.queryParameters['ref'];
//         print("ref : $ref");
//         return PaymentStatus(message: ref.toString());
//       },
//     ),
//     GoRoute(
//         path: '/HomeScreen',
//         builder: (context, state) {
//           final ref = state.uri.queryParameters['ref'];
//           print("ref : $ref");
//           return HomeScreen(sliders: []);
//         }),
//     GoRoute(
//       path: '/register',
//       builder: (context, state) => RegisterUser(),
//     ),
//     GoRoute(
//       path: '/properties',
//       builder: (context, state) => PropertiesScreen(
//         isSelector: true,
//         purposeId: -1,
//       ),
//     ),
//     GoRoute(
//       path: '/tickets',
//       builder: (context, state) => TicketsScreen(),
//     ),
//     GoRoute(
//       path: '/packages',
//       builder: (context, state) => MyPackagesScreen(),
//     ),
//     GoRoute(
//       path: '/orders',
//       builder: (context, state) => OrdersScreen(),
//     ),
//     GoRoute(
//       path: '/questions',
//       builder: (context, state) => QuestionsScreen(),
//     ),
//   ],
// );
