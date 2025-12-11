import 'package:anjuman_committee/main.dart';
import 'package:anjuman_committee/res/routes/routes_name.dart';
import 'package:anjuman_committee/views/auth/login/login.dart';
import 'package:anjuman_committee/views/auth/signup/signup.dart';
import 'package:anjuman_committee/views/other/contact/contacts.dart';
import 'package:anjuman_committee/views/other/hook/my_hook.dart';
import 'package:anjuman_committee/views/other/payment_gateway/razor_payment_screen.dart';
import 'package:get/get.dart';

import '../../views/auth/splash/Splash.dart';
import '../../views/other/animation/my_animation.dart';
import '../../views/other/counter_screen/counter_screen.dart';
import '../../views/other/my_gesture_detector/my_gesture_detector.dart';
import '../../views/other/notification/notification_screen.dart';
import '../../views/other/user_details/user_details_screen.dart';

class AppRoutes {
  static appRoutes() => [
    GetPage(
      name: RoutesName.splashScreen,
      page: () => Splash(),
      transition: Transition.fadeIn,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.loginScreen,
      page: () => Login(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.signupScreen,
      page: () => Signup(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.homeScreen,
      page: () => MyHomePage(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.notificationScreen,
      page: () => NotificationScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RoutesName.paymentScreen,
      page: () => RazorPaymentScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 800),
    ),
    GetPage(name: RoutesName.contactScreen, page: () => Contacts()),
    GetPage(
      name: RoutesName.myGestureDetectorScreen,
      page: () => MyGestureDetector(),
    ),
    GetPage(name: RoutesName.myAnimationScreen, page: () => MyAnimation()),
    GetPage(name: RoutesName.counterScreen, page: () => CounterScreen()),
    GetPage(name: RoutesName.userDetailScreen, page: () => UserDetailsScreen()),
    GetPage(name: RoutesName.hookScreen, page: () => MyHook()),

  ];
}
