import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:safe_word/core/components/marker_component.dart';

import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/extension/media_query_extension.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';
import 'package:safe_word/src/presentation/home/widget/custom_dropdown_widget.dart';
import 'package:safe_word/src/presentation/home/widget/draggable_widget.dart';
import 'package:speech_balloon/speech_balloon.dart';

import 'package:widget_to_marker/widget_to_marker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AuthController _authController;
  late final AnimationController _expandController;
  late final Animation<double> _expandAnimation;
  late Animation<Offset> offset;
  BitmapDescriptor? pinLocationIcon;
  bool isSelected = false;
  BitmapDescriptor? stripeIcon;
  BitmapDescriptor? circleIcon;
  Set<Polygon> _polygons = {};
  double heading = 45; // Initial heading in degrees
  bool isFirstTime = false;

  late CustomInfoWindowController customInfoWindowController;
  Completer<CustomInfoWindowController> completer = Completer();

  @override
  void initState() {
    super.initState();
    customInfoWindowController = CustomInfoWindowController();
    if (mounted) {
      setState(() {
        isFirstTime = true;
      });
    }
    init();
  }

  void setIsSelected() {
    if (mounted) {
      setState(() {
        isSelected = !isSelected;
        if (isSelected) {
          _expandController.forward();
        } else {
          _expandController.reverse();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<AuthController>(builder: (controller) {
        if ((controller.latitude == null || controller.longitude == null)) {
          return Center(
            child: Utils.showCircularProgressIndicator(),
          );
        } else {
          return Stack(
            children: [
              // Google Map
              Stack(
                children: [
                  GoogleMap(
                    markers: _authController.markers,
                    polygons: _polygons,
                    initialCameraPosition: CameraPosition(
                      zoom: 17,
                      target:
                          LatLng(controller.latitude!, controller.longitude!),
                    ),
                    myLocationEnabled: false,
                    mapType: MapType.satellite,
                    zoomControlsEnabled: false,
                    minMaxZoomPreference: const MinMaxZoomPreference(17, 19),
                    onTap: (_) {
                      customInfoWindowController.hideInfoWindow!();
                    },
                    onCameraMove: (position) {
                      customInfoWindowController.onCameraMove!();
                    },
                    compassEnabled: false,
                    myLocationButtonEnabled: false,
                    onMapCreated: (controller) async {
                      _authController.googleMapController = controller;
                      customInfoWindowController.googleMapController =
                          controller;
                      if (isFirstTime) {
                        _authController.markers.clear();
                        _authController.markers.add(Marker(
                          markerId: const MarkerId("1"),
                          icon: await const TextOnImageOne().toBitmapDescriptor(
                            imageSize: const Size(400, 400),
                          ),
                          onTap: () {
                            if (customInfoWindowController.addInfoWindow !=
                                null) {
                              customInfoWindowController.addInfoWindow!(
                                  SpeechBalloon(
                                      nipLocation: NipLocation.bottom,
                                      borderColor: Colors.green,
                                      height: 50,
                                      width: 50,
                                      borderRadius: 40,
                                      offset: const Offset(0, -1),
                                      child: Container(
                                        margin: const EdgeInsets.all(8.0),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: DynamicColors.greenColor,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: Text(
                                              "Me",
                                              style: outrequeBoldStyle(
                                                  fontSize: 17.39,
                                                  fontWeight: FontWeight.w700,
                                                  color:
                                                      DynamicColors.blackColor),
                                            ),
                                          ),
                                        ),
                                      )),
                                  LatLng(_authController.latitude!,
                                      _authController.longitude!));
                              setState(() {
                                isFirstTime = false;
                              });
                            } else {}
                          },
                          anchor: const Offset(0.5, 0.5),
                          position: LatLng(_authController.latitude!,
                              _authController.longitude!),
                        ));
                      }

                      setState(() {});
                      _updatePolygon();
                    },
                  ),
                  // Ensure CustomInfoWindow is present
                  CustomInfoWindow(
                    controller: customInfoWindowController,
                    width: 120,
                    height: 50,
                    offset: 20,
                  ),
                ],
              ),

              // Todo Setting  Drawer
              SafeArea(
                child: GestureDetector(
                  onTap: () {
                    controller.scaffoldKey.currentState!.openDrawer();
                  },
                  child: Card(
                    elevation: 6.0,
                    color: DynamicColors.whiteColor,
                    margin: EdgeInsets.only(left: 10.w),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50.r)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.settings,
                        color: DynamicColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ),
              // Todo Notification
              SafeArea(
                child: Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.notificationScreen);
                    },
                    child: Card(
                      elevation: 6.0,
                      color: DynamicColors.whiteColor,
                      margin: EdgeInsets.only(right: 10.w),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50.r)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          CupertinoIcons.bell_solid,
                          color: DynamicColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                bottom: context.height * .35,
                left: 10,
                child: GestureDetector(
                  onTap: () {
                    controller.setIsProfile = true;
                  },
                  child: Container(
                    // width: 129.w,
                    height: 44.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                    ),
                    decoration: BoxDecoration(
                      color: DynamicColors.primaryColor,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20.r,
                          backgroundColor: DynamicColors.whiteColor,
                          backgroundImage: NetworkImage(dummyProfile),
                        ),
                        5.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                "Sara",
                                style: outrequeBoldStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: DynamicColors.whiteColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Flexible(
                              child: Text(
                                "last check-in",
                                style: outrequeLightStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w300,
                                  color: DynamicColors.whiteColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: context.height * .42,
                right: 10,
                child: Container(
                  width: Platform.isIOS
                      ? (!UserSingleton().isUser &&
                              controller.draggableMode ==
                                  DraggableMode.recentActivity)
                          ? 153.w
                          : null
                      : (!UserSingleton().isUser &&
                              controller.draggableMode ==
                                  DraggableMode.recentActivity)
                          ? 153.w
                          : 129.w,
                  height: (!UserSingleton().isUser &&
                          controller.draggableMode ==
                              DraggableMode.recentActivity)
                      ? 74.h
                      : 44.h,
                  padding: (!UserSingleton().isUser &&
                          controller.draggableMode ==
                              DraggableMode.recentActivity)
                      ? EdgeInsets.only(left: 5.w)
                      : EdgeInsets.symmetric(horizontal: 5.w),
                  decoration: BoxDecoration(
                    color: DynamicColors.primaryColor,
                    borderRadius: BorderRadius.circular(
                        (!UserSingleton().isUser &&
                                controller.draggableMode ==
                                    DraggableMode.recentActivity)
                            ? 15.r
                            : 50.r),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: (!UserSingleton().isUser &&
                                    controller.draggableMode ==
                                        DraggableMode.recentActivity)
                                ? 5
                                : 1),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: (!UserSingleton().isUser &&
                                      controller.draggableMode ==
                                          DraggableMode.recentActivity)
                                  ? CrossAxisAlignment.start
                                  : CrossAxisAlignment.center,
                              children: [
                                if (!UserSingleton().isUser &&
                                    controller.draggableMode ==
                                        DraggableMode.recentActivity)
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 20.r,
                                        backgroundColor:
                                            DynamicColors.whiteColor,
                                        backgroundImage:
                                            NetworkImage(dummyProfile),
                                      ),
                                      5.w.horizontalSpace,
                                      Text(
                                        "john",
                                        style: outrequeBoldStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w700,
                                          color: DynamicColors.whiteColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                if (UserSingleton().isUser ||
                                    controller.draggableMode ==
                                        DraggableMode.emergencyMode)
                                  CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor: DynamicColors.whiteColor,
                                    backgroundImage: NetworkImage(dummyProfile),
                                  ),
                                5.w.horizontalSpace,
                                if (UserSingleton().isUser ||
                                    controller.draggableMode ==
                                        DraggableMode.emergencyMode)
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Row(
                                          children: [
                                            Text(
                                              "John",
                                              style: outrequeBoldStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w700,
                                                color: DynamicColors.whiteColor,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "last check-in",
                                          style: outrequeLightStyle(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w300,
                                            color: DynamicColors.whiteColor,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      )
                                    ],
                                  ),
                              ],
                            ),
                            if (!UserSingleton().isUser &&
                                controller.draggableMode ==
                                    DraggableMode.recentActivity)
                              5.h.verticalSpace,
                            if (!UserSingleton().isUser &&
                                controller.draggableMode ==
                                    DraggableMode.recentActivity)
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  "last check-in",
                                  style: outrequeLightStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w300,
                                      color: DynamicColors.whiteColor),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (!UserSingleton().isUser &&
                          controller.draggableMode ==
                              DraggableMode.recentActivity)
                        Positioned(
                          right: 5,
                          top: 5,
                          child: Container(
                            // width: 34.h,
                            height: 21.h,
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(42.r),
                            ),
                            child: Center(
                              child: Text(
                                "Admin",
                                style: outrequeRegularStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: DynamicColors.primaryColor),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: context.height * .28,
                left: 10,
                right: 10,
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.checkInScreen);
                              },
                              child: Card(
                                color: DynamicColors.whiteColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0, vertical: 5),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        ImageString.checkInImage,
                                        width: 13.w,
                                      ),
                                      10.w.horizontalSpace,
                                      Text(
                                        "Check-In",
                                        style: outrequeBoldStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: DynamicColors.blackColor,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: context.screenWidth * .01,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.geoFencingScreen);
                              },
                              child: Card(
                                color: DynamicColors.whiteColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0, vertical: 5),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        ImageString.geoFencingImage,
                                        width: 13.w,
                                      ),
                                      10.w.horizontalSpace,
                                      Text(
                                        "Geo-fencing",
                                        style: outrequeBoldStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: DynamicColors.blackColor,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _authController.getCurrentLcoation();
                        },
                        child: Container(
                          width: 32.w,
                          height: 32.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: DynamicColors.whiteColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: SvgPicture.asset(
                                ImageString.locationShareImage),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),

              // Todo DropDown
              CustomDropdownFamilyWidget(
                controller: controller,
                expandAnimation: _expandAnimation,
                onCallBack: () {
                  setIsSelected();
                },
                offset: offset,
              ),
              GetBuilder<AuthController>(builder: (controller) {
                return DraggableWidget(controller: controller);
              }),
            ],
          );
        }
      }),
    );
  }

  void init() async {
    _expandController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _expandAnimation = CurvedAnimation(
      parent: _expandController,
      curve: Curves.easeInOut,
    );
    offset = Tween<Offset>(begin: const Offset(5.0, 0.0), end: Offset.zero)
        .animate(_expandController);

    if (Get.isRegistered<AuthController>()) {
      _authController = Get.find<AuthController>();
    } else {
      _authController = Get.put(AuthController());
    }

    // Todo Get Curent Location
    _authController.getCurrentLcoation(isFromHomeScreen: true).then((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _authController.getEmergencyDisaster(homeApiRepository: getIt());
        _initializeCompass();
      });
    });
  }

  void _initializeCompass() {
    FlutterCompass.events?.listen((CompassEvent event) {
      if (event.heading != null && mounted) {
        setState(() {
          heading = event.heading!;
          _updatePolygon();
        });
      }
    });
  }

  void _updatePolygon() {
    _polygons = {
      Polygon(
        polygonId: const PolygonId("light_cone"),
        points: _calculateConePoints(
          LatLng(_authController.latitude!, _authController.longitude!),
          heading,
          45,
          200,
        ),
        fillColor: Colors.green.withOpacity(0.5),
        strokeWidth: 0,
      ),
    };
  }

  List<LatLng> _calculateConePoints(
      LatLng center, double heading, double angle, double radius) {
    List<LatLng> points = [center];

    double toRadians(double degree) => degree * (pi / 180);

    for (double i = -angle / 2; i <= angle / 2; i += 5) {
      double theta = toRadians(heading + i);
      double lat = center.latitude + (radius / 111000) * cos(theta);
      double lng = center.longitude +
          (radius / (111000 * cos(toRadians(center.latitude)))) * sin(theta);
      points.add(LatLng(lat, lng));
    }

    points.add(center);
    return points;
  }
}
