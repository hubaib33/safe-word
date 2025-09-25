import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:geocoding/geocoding.dart' as geo_coding;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/data/network/base_api_services.dart';
import 'package:safe_word/core/data/network/network_api_services.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../../core/entities/suggestion_model.dart';
import '../../../../core/routes/routes.dart';

class SetRadiusScreen extends StatefulWidget {
  const SetRadiusScreen({super.key});

  @override
  State<SetRadiusScreen> createState() => _SetRadiusScreenState();
}

class _SetRadiusScreenState extends State<SetRadiusScreen> {
  late AuthController _authController;
  TextEditingController searchLocationController = TextEditingController();
  BaseApiServices networkApiServices = NetworkApiServices();
  Timer? onStoppedTyping;
  List<Suggestion> suggestionList = [];
  late GoogleMapController googleMapController;
  double? latitude;
  double? longitude;
  String? formattedAddress;
  Set<Circle> circles = {};
  double radius = 100;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      _authController = Get.find<AuthController>();
    } else {
      _authController = Get.put(AuthController());
    }
    _authController.getCurrentLcoation();
  }

  _onChangeHandler() async {
    const duration = Duration(milliseconds: 500);
    onStoppedTyping = Timer(duration, () => stopTyping());
  }

  stopTyping() async {
    searchAPI(searchLocationController.text);
  }

  void _intializedPostiionCircle(LatLng latlng) async {
    setState(() {
      circles.add(Circle(
        circleId: const CircleId("custom_circle"),
        center: latlng,
        radius: radius, // Radius in meters
        strokeWidth: 2, // Circle outline thickness
        strokeColor: const Color(0xff1073EB), // Outline color
        fillColor:
            const Color(0xff1073EB).withOpacity(0.3), // Inner circle color
      ));
    });
  }

  void _updateCameraZoom() async {
    double zoomLevel = _calculateZoomLevel(radius);
    googleMapController.animateCamera(CameraUpdate.newLatLngZoom(
        LatLng(latitude ?? _authController.latitude!,
            longitude ?? _authController.longitude!),
        zoomLevel));
  } // Adjust zoom level based on the radius

  double _calculateZoomLevel(double radius) {
    double scale = radius / 500; // 500 meters as a reference
    double zoom = 16 - (scale * 1.5); // Adjust the zoom dynamically
    return zoom.clamp(10.0, 16.0); // Prevent zoom from going too far in/out
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
            child: Column(
              children: [
                const ContainerHeader(
                  title: "Geo-fencing Address",
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        textFieldWidget(),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          formattedAddress ?? "",
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: Color(0xff1073EB),
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                      ],
                    ),
                  ),
                ),
                10.verticalSpace,
                controller.latitude == null || controller.longitude == null
                    ? const Center(child: SizedBox())
                    : Expanded(
                        child: Stack(
                          children: [
                            GoogleMap(
                              minMaxZoomPreference:
                                  const MinMaxZoomPreference(0, 16),
                              onMapCreated: (controller) async {
                                googleMapController = controller;
                                final place =
                                    await geo_coding.placemarkFromCoordinates(
                                        _authController.latitude!,
                                        _authController.longitude!);
                                String formattedAddress =
                                    "${place.first.street}, ${place.first.subLocality}, ${place.first.locality}, ${place.first.administrativeArea}, ${place.first.country}";
                                this.formattedAddress = formattedAddress;
                                _intializedPostiionCircle(LatLng(
                                    _authController.latitude!,
                                    _authController.longitude!));
                                setState(() {});
                              },
                              circles: circles,
                              zoomControlsEnabled: false,
                              compassEnabled: false,
                              initialCameraPosition: CameraPosition(
                                target: LatLng(controller.latitude!,
                                    controller.longitude!),
                                zoom: 17,
                              ),
                            ),
                            Positioned(
                              bottom: 20,
                              right: 15,
                              left: 15,
                              child: Column(
                                children: [
                                  Container(
                                    height: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50.0),
                                      color: const Color(0xff1073EB),
                                    ),
                                    child: Row(
                                      children: [
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            child: Text(
                                              "$radius meters",
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xffECF4FF)),
                                            )),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                            child: FlutterSlider(
                                          onDragging: (handlerIndex, lowerValue,
                                              upperValue) async {
                                            radius = lowerValue;
                                            _updateCameraZoom();
                                            setState(() {});

                                            // final controller = await mapController.future;
                                            // controller.animateCamera(
                                            //   CameraUpdate.newCameraPosition(
                                            //     CameraPosition(
                                            //       target: _currentLocation!,
                                            //       zoom: _zoom,
                                            //     ),
                                            //   ),
                                            // );

                                            _intializedPostiionCircle(LatLng(
                                                latitude ??
                                                    _authController.latitude!,
                                                longitude ??
                                                    _authController
                                                        .longitude!));
                                          },
                                          handlerWidth: 20,
                                          handler: FlutterSliderHandler(
                                              child: Container(
                                            margin: const EdgeInsets.all(1),
                                            decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color(0xff19E67C)),
                                          )),
                                          trackBar: FlutterSliderTrackBar(
                                              inactiveTrackBar: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  color:
                                                      const Color(0xffECF4FF)),
                                              activeTrackBar: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  color:
                                                      const Color(0xffECF4FF))),
                                          values: [
                                            radius,
                                          ],
                                          max: 500,
                                          min: 100,
                                        )),
                                      ],
                                    ),
                                  ),
                                  10.verticalSpace,
                                  CustomButton(
                                    title: "Next",
                                    onPressed: () {
                                      Get.toNamed(Routes.setUpAutoCheckIns);
                                    },
                                    btnColor: DynamicColors.greenColor,
                                  ),
                                ],
                              ),
                            ),
                            suggestionList.isNotEmpty
                                ? Positioned(
                                    top: -10,
                                    left: 0,
                                    right: 0,
                                    child: SizedBox(
                                      // height: context.screenHeight * .20,
                                      child: Card(
                                        color: Colors.white,
                                        child: SingleChildScrollView(
                                          child: Column(
                                            children:
                                                suggestionList.map((data) {
                                              return ListTile(
                                                title: Text(data.description),
                                                onTap: () async {
                                                  searchLocationController
                                                      .text = data.description;
                                                  formattedAddress =
                                                      data.description;
                                                  suggestionList.clear();
                                                  List<geo_coding.Location>
                                                      location =
                                                      await geo_coding
                                                          .locationFromAddress(
                                                              searchLocationController
                                                                  .text);
                                                  latitude =
                                                      location.first.latitude;
                                                  longitude =
                                                      location.first.longitude;

                                                  _intializedPostiionCircle(
                                                      LatLng(
                                                          latitude ??
                                                              _authController
                                                                  .latitude!,
                                                          longitude ??
                                                              _authController
                                                                  .longitude!));
                                                  _updateCameraZoom();
                                                  setState(
                                                      () {}); // Clear suggestion list on select
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ),
              ],
            ),
          ));
    });
  }

  Future<void> searchAPI(String input) async {
    final request =
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?key=AIzaSyC_-hLFYGAJC_IBMnFBKZLq2IS1qr7tJgQ&input=$input';
    final result = await networkApiServices.getGetApiResponse(request);
    if ((result["predictions"] as List<dynamic>).isNotEmpty) {
      setState(() {
        suggestionList = result['predictions']
            .map<Suggestion>((p) => Suggestion(p['place_id'], p['description']))
            .toList();
      });
    } else {
      setState(() {
        suggestionList = [];
      });
    }
  }

  Widget textFieldWidget() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: TextFormFieldComponent(
        onChange: (onChanged) {
          if (onChanged.isNotEmpty) {
            _onChangeHandler();
          } else {
            searchLocationController.clear();
            _onChangeHandler();
          }
        },
        textEditingController: searchLocationController,
        isDense: true,
        hintStyle: outrequeLightStyle(
          color: DynamicColors.blackColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w300,
        ),
        style: outrequeLightStyle(
          color: DynamicColors.blackColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
        ),
        contentPadding: EdgeInsets.zero,
        prefixIcon: Container(
          height: 20.h,
          width: 20.h,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(ImageString.dropImage)),
          ),
          child: Center(
              child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: SvgPicture.asset(
              height: 15.h,
              width: 15.h,
              ImageString.searchImage,
              colorFilter:
                  ColorFilter.mode(DynamicColors.primaryColor, BlendMode.srcIn),
            ),
          )),
        ),
        cursorColor: DynamicColors.primaryColor,
        fillColor: DynamicColors.whiteColor.withOpacity(0.21),
        hintText: "Name Your Current Location",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: DynamicColors.whiteColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: DynamicColors.whiteColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: DynamicColors.whiteColor, width: 1),
        ),
        suffixIcon: searchLocationController.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  searchLocationController.clear();
                  suggestionList = [];
                  setState(() {});
                },
                icon: const Icon(CupertinoIcons.clear),
                color: DynamicColors.primaryColor,
              )
            : null,
      ),
    );
  }
}
