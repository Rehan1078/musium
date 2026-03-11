import 'package:get/get.dart';
import 'package:musium/presentation/appnavigator/app_navigator.dart';
import 'package:musium/presentation/login/view/login_screen.dart';
import 'package:musium/presentation/signIn/view/signin_screen.dart';
import '../../presentation/onboarding/view/onboarding_screen.dart';
import '../../presentation/splash/view/splash_screen.dart';
import 'package:musium/presentation/folder/view/folder_screen.dart';
import 'package:musium/presentation/playlist/view/playlist_screen.dart';
import 'package:musium/presentation/song/view/song_screen.dart';
import 'routenames.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),

    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
    ),

    GetPage(
      name: AppRoutes.signin,
      page: () => SignInScreen(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => LogInScreen(),
    ),

    GetPage(
      name: AppRoutes.appnav,
      page: () => AppNavigator(),
    ),

    GetPage(
      name: AppRoutes.folder,
      page: () => FolderScreen(),
    ),

    GetPage(
      name: AppRoutes.playlist,
      page: () => PlaylistScreen(),
    ),

    GetPage(
      name: AppRoutes.song,
      page: () => SongScreen(),
    ),
  ];
}