import 'dart:async';
import 'dart:developer';
import 'package:background_location_tracker/background_location_tracker.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:safe_word/core/data/environment/environment.dart';
import 'package:safe_word/core/routes/app_routes.dart';

import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';

import 'package:safe_word/src/repository/auth/auth_api_repository.dart';
import 'package:safe_word/src/repository/auth/auth_http_repository.dart';
import 'package:safe_word/src/repository/home/home_api_repository.dart';
import 'package:safe_word/src/repository/home/home_http_repository.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

String dummyProfile =
    "https://www.itdp.org/wp-content/uploads/2021/06/avatar-man-icon-profile-placeholder-260nw-1229859850-e1623694994111.jpg";

@pragma('vm:entry-point')
void backgroundCallback() async {
  WidgetsFlutterBinding.ensureInitialized();
  BackgroundLocationTrackerManager.handleBackgroundUpdated(
    (data) async => Repo().update(data),
  );
}

class Repo {
  static Repo? instance;
  Repo._();

  factory Repo() => instance ??= Repo._();
  Future<void> update(BackgroundLocationUpdateData data) async {
    log(data.lat.toString());
    log(data.lon.toString());
  }
}

void main() async {
  const String enviroment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: Environment.Dev,
  );

  Environment().initConfig(enviroment);
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    systemNavigationBarColor: DynamicColors.primaryColor,
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  servicesLocator(); // Initializing service locator for dependency injection

  await BackgroundLocationTrackerManager.initialize(
    backgroundCallback,
    config: const BackgroundLocationTrackerConfig(
      loggingEnabled: false,
      androidConfig: AndroidConfig(
        notificationIcon: 'explore',
        trackingInterval: Duration(seconds: 10),
        distanceFilterMeters: null,
        channelName: "Testing",
      ),
      iOSConfig: IOSConfig(
        distanceFilterMeters: 20,
        activityType: ActivityType.FITNESS,
        restartAfterKill: true,
      ),
    ),
  );
  
  runApp(const MyApp());

}

GetIt getIt = GetIt.instance;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          builder: (context, child) => ScrollConfiguration(
            behavior: MyBehaviour(),
            child: BotToastInit()(context, child),
          ),
          debugShowCheckedModeBanner: false,
          title: 'Safe Word',
          theme: ThemeData(
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: DynamicColors.whiteColor,
              selectionColor: DynamicColors.primaryColor,
              selectionHandleColor: DynamicColors.primaryColor,
            ),
            fontFamily: "Outreque",
            primarySwatch: Colors.blue,
            textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
          ),
          initialRoute: AppRoutes.intialScreen,
          getPages: AppRoutes.routes,
          navigatorObservers: [routeObserver],
        );
      },
    );
  }
}

class MyBehaviour extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

// Function for initializing service locator
void servicesLocator() {
  getIt.registerLazySingleton<AuthApiRepository>(() => AuthHttpRepository());
  getIt.registerLazySingleton<HomeApiRepository>(() => HomeHttpRepository());
}
