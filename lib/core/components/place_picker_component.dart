import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/data/network/base_api_services.dart';
import 'package:safe_word/core/data/network/network_api_services.dart';
import 'package:safe_word/core/entities/suggestion_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'dart:async';

import 'package:safe_word/src/controller/auth_controller.dart';

class SearchPlaceAPI extends StatefulWidget {
  const SearchPlaceAPI({
    super.key,
  });

  @override
  State<SearchPlaceAPI> createState() => _SearchPlaceAPIState();
}

class _SearchPlaceAPIState extends State<SearchPlaceAPI> {
  bool isFromFencing = Get.arguments?["isFromFencing"] ?? false;
  bool isFromFencingType = Get.arguments?["isFromFencingType"] ?? false;

  late AuthController _authController;
  TextEditingController searchLocationController = TextEditingController();
  BaseApiServices networkApiServices = NetworkApiServices();
  Timer? onStoppedTyping;
  List<Suggestion> suggestionList = [];
  final Set<Marker> _marker = {};
  late GoogleMapController googleMapController;
  double? latitude;
  double? longitude;
  String? formattedAddress;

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

  setMarker() async {
    _marker.add(Marker(
      markerId: const MarkerId("1"),
      icon: BitmapDescriptor.defaultMarker,
      position: LatLng(latitude ?? _authController.latitude!,
          longitude ?? _authController.longitude!),
    ));
    googleMapController
        .animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
      target: LatLng(latitude ?? _authController.latitude!,
          longitude ?? _authController.longitude!),
      zoom: 17,
    )));
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
            child: Column(
              children: [
                ContainerHeader(
                  title: isFromFencing
                      ? "Geo-fencing Address"
                      : isFromFencingType
                          ? "Geo-fencing type"
                          : "Set Radius",
                ),
                (isFromFencing || isFromFencingType)
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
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
                                color: Colors.white,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                          ],
                        ),
                      )
                    : Container(
                        margin: const EdgeInsets.all(8.0),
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
                              height: 15,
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
                          ],
                        ),
                      ),
                controller.latitude == null || controller.longitude == null
                    ? const Center(child: SizedBox())
                    : Expanded(
                        child: Stack(
                          children: [
                            GoogleMap(
                              minMaxZoomPreference:
                                  const MinMaxZoomPreference(17, 19),
                              onMapCreated: (controller) async {
                                googleMapController = controller;
                                final place = await placemarkFromCoordinates(
                                    _authController.latitude!,
                                    _authController.longitude!);
                                String formattedAddress =
                                    "${place.first.street}, ${place.first.subLocality}, ${place.first.locality}, ${place.first.administrativeArea}, ${place.first.country}";
                                this.formattedAddress = formattedAddress;
                                setMarker();
                                setState(() {});
                              },
                              markers: _marker,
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
                              child: CustomButton(
                                title: "Next",
                                onPressed: () {},
                                btnColor: DynamicColors.greenColor,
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
                                                  List<Location> location =
                                                      await locationFromAddress(
                                                          searchLocationController
                                                              .text);
                                                  latitude =
                                                      location.first.latitude;
                                                  longitude =
                                                      location.first.longitude;

                                                  setMarker();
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
          color: DynamicColors.whiteColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w300,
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
                  ColorFilter.mode(DynamicColors.whiteColor, BlendMode.srcIn),
            ),
          )),
        ),
        fillColor: DynamicColors.blackColor.withOpacity(0.21),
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
                color: DynamicColors.whiteColor,
              )
            : null,
      ),
    );
  }
}
