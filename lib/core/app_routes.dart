import 'package:get/get.dart';
import 'package:skin_firts_app/screens/Authentication/forgot_password_screen.dart';
import 'package:skin_firts_app/screens/Authentication/login_screen.dart';
import 'package:skin_firts_app/screens/Authentication/signup_screen.dart';
import 'package:skin_firts_app/screens/Home/bottom_navigation_bar.dart';
import 'package:skin_firts_app/screens/Splash/splash_screen.dart';
import 'package:skin_firts_app/screens/chats/chat_screen.dart';
import 'package:skin_firts_app/screens/chats/view_chat_screen.dart';
import 'package:skin_firts_app/screens/profile/profile_screen.dart';
import 'package:skin_firts_app/screens/profile/view_profile.dart';
import 'package:skin_firts_app/screens/profile/view_settings.dart';
import 'package:skin_firts_app/screens/register/register_screen.dart';
import 'package:skin_firts_app/screens/settings/view_notification_settings.dart';
import 'package:skin_firts_app/screens/settings/view_privacy.dart';
import 'package:skin_firts_app/screens/settings/view_pwd_manager.dart';

//------------------------------------------------------------------------------------------------------------

class AppRoutes {
  static const String splash = '/splash';
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgotPassword';
  static const String home = '/home';
  static const String signup = '/signup';
  static const String profile = '/profile';
  static const String viewProfile = '/viewProfile';
  static const String settings = '/settings';
  static const String privacy = '/privacy';
  static const String notifications = '/notifications';
  static const String viewPwdManager = '/viewPwdManager';
  static const String chatScreen = '/chatScreen';
  static const String chatDetail = '/chatDetail';

  //----------------------------------------------------------------------------------------------------------

  static List<GetPage> pages = [
    GetPage(name: splash, page: () => SplashScreen()),
    GetPage(name: register, page: () => const RegisterScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: forgotPassword, page: () => const ForgotPasswordScreen()),
    GetPage(name: home, page: () => const BottomBarView()),
    GetPage(name: signup, page: () => const SignupScreen()),
    GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(name: viewProfile, page: () => const ViewProfile()),
    GetPage(name: settings, page: () => const ViewSettings()),
    GetPage(name: privacy, page: () => const ViewPrivacy()),
    GetPage(name: notifications, page: () => const ViewNotifications()),
    GetPage(name: viewPwdManager, page: () => const ViewPwdManager()),
    GetPage(name: chatScreen, page: () => const ChatScreen()),
    GetPage(name: chatDetail, page: () => ChatDetailScreen(doctorName: Get.arguments['doctorName'], doctorImage: Get.arguments['doctorImage'],),),
  ];
}
