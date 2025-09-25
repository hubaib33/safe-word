import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:safe_word/core/services/splash/splash_services.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/src/controller/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late AuthController _authController;
  
  @override
  void initState() {
    super.initState();

    // Future.delayed(const Duration(seconds: 2), () {
    //   UserSingleton().setToken = null;
    //   if (UserSingleton().isUser) {
    //     Get.offAllNamed(Routes.onboardScreen);
    //   } else {
    //     Get.offAllNamed(Routes.selectedScreen);
    //   }
    // });
    if (Get.isRegistered<AuthController>()) {
      _authController = Get.find<AuthController>();
    } else {
      _authController = Get.put(AuthController());
    }
  
    getAppData();
  }

  getAppData() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return;
      }
    }

    if (serviceEnabled) {
      var status = await Permission.locationWhenInUse.status;
      if (!status.isGranted) {
        var status = await Permission.locationWhenInUse.request();
        if (status.isGranted) {
          _authController.getCurrentLcoation();
          SplashServices().checkAuthentication();
        }
        if (status.isPermanentlyDenied) {
          //When the user previously rejected the permission and select never ask again
          //Open the screen of settings
          await openAppSettings();
        }
      } else {
        SplashServices().checkAuthentication();
      }
    } else {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await Geolocator.isLocationServiceEnabled();

        if (!serviceEnabled) {
          return;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: Stack(
        children: [
          Center(
            child: SvgPicture.asset(ImageString.appLogo),
          ),
          // Positioned.fill(
          //   bottom: 40.h,
          //   child: SizedBox(
          //       child: SvgPicture.asset(
          //     ImageString.roundImage,
          //     width: context.screenWidth,
          //     height: context.screenHeight,
          //     fit: BoxFit.cover,
          //   )),
          // ),
          // Positioned(
          //     bottom: -5,
          //     child: SvgPicture.asset(
          //       ImageString.round1Image,
          //       width: context.screenWidth,
          //       height: context.screenHeight,
          //       fit: BoxFit.cover,
          //     ))
        ],
      ),
    );
  }
}
