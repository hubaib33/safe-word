import 'dart:convert';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:location/location.dart';
import 'package:mobile_device_identifier/mobile_device_identifier.dart';
import 'package:safe_word/core/components/dialog.dart';
import 'package:safe_word/core/components/marker_component.dart';
import 'package:safe_word/core/entities/check_in_management_model.dart'
    as check_in;
import 'package:safe_word/core/entities/circle_model.dart' as circle_model;
import 'package:safe_word/core/entities/circle_roles_model.dart' as circle;
import 'package:safe_word/core/entities/get_circle_model.dart' as get_circles;
import 'package:safe_word/core/entities/on_board_model.dart';
import 'package:safe_word/core/entities/payment_model.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/services/session_controller/session_controller.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';
import 'package:safe_word/src/repository/auth/auth_repository.dart';
import 'package:safe_word/src/repository/home/home_api_repository.dart';
import 'package:geocoding/geocoding.dart' as geo_coding;
import 'package:widget_to_marker/widget_to_marker.dart';

class AuthController extends GetxController {
// **********************************  OnBoard Start **********************************

  List<OnBoardModel> onBoardModelList = [
    OnBoardModel(
        title: 'Stay Connected',
        description:
            "Stay connected with your loved ones using real-time location sharing and activity updates. Safety starts here!"),
    OnBoardModel(
        title: 'Instant Alerts',
        description:
            "Send SOS alerts instantly during emergencies. Notify your Circle with just a tap."),
    OnBoardModel(
        title: 'Smart Safety Features',
        description:
            "Set up geofences, scheduled check-ins, and auto-alerts to ensure peace of mind every day."),
  ];

  PageController pageController = PageController(initialPage: 0);
  int currentIndex = 0;

  bool get isSkip => currentIndex == onBoardModelList.length - 1;

  set setCurrentIndex(int index) {
    currentIndex = index;
    update();
  }

// **********************************  OnBoard End **********************************

// ********************************** Log IN Start ************************************

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _isObsecure = false;
  bool get isObsecure => _isObsecure;
  setObsecure() {
    _isObsecure = !isObsecure;
    update();
  }

  bool _isLogInLoading = false;
  bool get isLoginLoading => _isLogInLoading;
  set setisLoginLoading(bool loading) {
    _isLogInLoading = loading;
    update();
  }

  GlobalKey<FormState> logInformKey = GlobalKey<FormState>();

  Future<void> loginApi({required AuthApiRepository signApiRepository}) async {
    final mobileDeviceIdentifier = await MobileDeviceIdentifier().getDeviceId();
    String encoded =
        base64.encode(utf8.encode(mobileDeviceIdentifier.toString()));
    if (longitude == null && latitude == null) {
      getCurrentLcoation();
      return;
    }
    final Map<String, dynamic> data = {
      "email": emailController.text,
      "password": passwordController.text,
      "device_token": "token",
      "device_identity": encoded,
      "lat": longitude,
      "long": latitude,
    };

    setisLoginLoading = true;
    await signApiRepository.loginApi(data).then((data) async {
      await SessionController().saveUserPrefrence(data.data);
      await SessionController().getUserPrefrences();
      if (kDebugMode) {
        print("Data  $data");
      }
      setisLoginLoading = false;
      BotToast.showText(text: "Login Successfully");
      Get.offAllNamed(Routes.entryPointScreen);
    }).onError((error, _) {
      if (kDebugMode) {
        print(error.toString());
      }
      setisLoginLoading = false;
      BotToast.showText(text: error.toString());
    });
  }

// ********************************** Log IN End *************************************

// ********************************** Sign Up Start **********************************
  PhoneNumber number = PhoneNumber(isoCode: 'US');
  TextEditingController emailcreateController = TextEditingController();
  TextEditingController passwordcreateController = TextEditingController();
  TextEditingController namecreateController = TextEditingController();
  TextEditingController phonecreateController = TextEditingController();
  TextEditingController confirmpasswordcreateController =
      TextEditingController();

  GlobalKey<FormState> signUpformKey = GlobalKey<FormState>();
  GlobalKey<FormState> createCircleformKey = GlobalKey<FormState>();
  XFile? signUpProfileImage;

  set setSignUpProfileImage(XFile image) {
    signUpProfileImage = image;
    update();
  }

  bool _isSignUpObsecure = false;
  bool get isSignUpObsecure => _isSignUpObsecure;
  setIsSignObsecure() {
    _isSignUpObsecure = !_isSignUpObsecure;
    update();
  }

  bool _isSignUpConfirmObsecure = false;
  bool get isSignUpConfirmObsecure => _isSignUpConfirmObsecure;
  setIsSignUpObsecure() {
    _isSignUpConfirmObsecure = !_isSignUpConfirmObsecure;
    update();
  }

  bool _isTermsAndCondition = false;
  bool get isTermsAndCondition => _isTermsAndCondition;

  setIsTermsAndCondition() {
    _isTermsAndCondition = !_isTermsAndCondition;
    update();
  }

  bool _isSignUpLoading = false;
  bool get isSignUpLoading => _isSignUpLoading;
  set setSignUpLoading(bool loading) {
    _isSignUpLoading = loading;
    update();
  }

  Future<void> signUpApi({required AuthApiRepository signApiRepository}) async {
    final mobileDeviceIdentifier = await MobileDeviceIdentifier().getDeviceId();
    String encoded =
        base64.encode(utf8.encode(mobileDeviceIdentifier.toString()));
    if (longitude == null && latitude == null) {
      getCurrentLcoation();
      return;
    }
    final Map<String, dynamic> data = {
      "email": emailcreateController.text,
      "full_name": namecreateController.text,
      "phone_number": phonecreateController.text,
      "password": passwordcreateController.text,
      "device_token": "token",
      "device_identity": encoded,
      "lat": longitude,
      "long": latitude,
    };

    setSignUpLoading = true;
    await signApiRepository
        .signUp(
            fields: data,
            file: signUpProfileImage != null
                ? File(signUpProfileImage!.path)
                : null)
        .then((data) async {
      if (kDebugMode) {
        print("Data  $data");
      }
      await SessionController().saveUserPrefrence(data.data);
      await SessionController().getUserPrefrences();
      setSignUpLoading = false;
      BotToast.showText(text: "OTP has been sent to your email.");
      Get.offAllNamed(Routes.verifcationScreen);
    }).onError((error, __) {
      if (kDebugMode) {
        print(error.toString());
      }
      setSignUpLoading = false;
    });
  }

  List<circle.Data> circlesRoles = [];
  String _selectedRole = "Select a here";
  String get selectedRole => _selectedRole;
  TextEditingController createCircleFullNameController =
      TextEditingController();

  set setSelectedRole(String role) {
    _selectedRole = role;
    update();
  }

  int? _selectedRoleId;
  int get selectedRoleId => _selectedRoleId!;

  set setSelectedRoleId(int role) {
    _selectedRoleId = role;
    update();
  }

  bool _getCircleRolesLoading = false;
  bool get getCircleRolesLoading => _getCircleRolesLoading;
  set setgetCircleRolesLoading(bool loading) {
    _getCircleRolesLoading = loading;
    update();
  }

  Future<void> getCircleRoles(
      {required AuthApiRepository getCircleRoleRepository}) async {
    setgetCircleRolesLoading = true;

    await getCircleRoleRepository.getCirclesRoles().then((data) {
      setgetCircleRolesLoading = false;
      circlesRoles.clear();
      circlesRoles.addAll(data.data ?? []);
    }).onError((error, _) {
      setgetCircleRolesLoading = false;
    });
  }

  bool _isSignUpCreateCircleLoading = false;
  bool get isSignUpCreateCircleLoading => _isSignUpCreateCircleLoading;
  set setSignUpCreateCircleLoading(bool loading) {
    _isSignUpCreateCircleLoading = loading;
    update();
  }

  Future<void> createCircle(
      {required AuthApiRepository createCircleApiRepository}) async {
    setSignUpCreateCircleLoading = true;
    final body = {
      "role_circle_id": selectedRoleId,
      "name": createCircleFullNameController.text.isNotEmpty
          ? createCircleFullNameController.text
          : "",
    };
    await createCircleApiRepository.createCircle(body).then((data) {
      setSignUpCreateCircleLoading = false;
      Get.toNamed(Routes.inviteMemberScreen, arguments: {
        "isFromCreateCircle":
            (UserSingleton().token == null || UserSingleton().token!.isEmpty)
                ? false
                : true
      });
      BotToast.showText(text: "Circle Has Been Created!");
    }).onError((error, _) {
      setSignUpCreateCircleLoading = false;
    });
  }

  List<circle_model.Data> circleModelList = [];
  String _selectedCircle = "Select a Circle Head.";
  String get selectedCircle => _selectedCircle;
  set setSelctedCircle(String cricleData) {
    _selectedCircle = cricleData;
    update();
  }

  bool _isCircleLoading = false;
  bool get isCircleLoading => _isCircleLoading;
  set setCircleLoading(bool loading) {
    _isCircleLoading = loading;
    update();
  }

  Future<void> getCircle(
      {required AuthApiRepository getCircleRepository}) async {
    setCircleLoading = true;
    await getCircleRepository.getCircles().then((data) {
      setCircleLoading = false;
      circleModelList.clear();
      circleModelList.addAll(data.data ?? []);
    }).onError((error, _) {
      setCircleLoading = false;
    });
  }

// ********************************** Sign Up End  **********************************

// ********************************** Sign Up Otp Screen Start **********************************

  final TextEditingController otpController = TextEditingController();

  bool _isOtpLoading = false;
  bool get isOtpLoading => _isOtpLoading;
  set setIsOtpLoading(bool loading) {
    _isOtpLoading = loading;
    update();
  }

  Future<void> otpVerify({required AuthApiRepository otpApiRepository}) async {
    setIsOtpLoading = true;
    final body = {
      "otp": otpController.text,
    };
    await otpApiRepository.verifyOtp(body).then((data) {
      setIsOtpLoading = false;
      BotToast.showText(text: "OTP verified successfully!");
      Get.toNamed(Routes.phoneNumberScreen);
    }).onError((error, _) {
      BotToast.showText(text: error.toString());
      setIsOtpLoading = false;
    });
  }

// ********************************** Sign Up Otp Screen End **********************************

// ********************************** Get User Profile & Edit Screen Start **********************************

  bool _isEditObsecure = false;
  bool get isEditObsecure => _isEditObsecure;
  setIsEditObsecure() {
    _isEditObsecure = !_isEditObsecure;
    update();
  }

  bool _isEditConfirmObsecure = false;
  bool get isEditConfirmObsecure => _isEditConfirmObsecure;
  setIsConfirmEditObsecure() {
    _isEditConfirmObsecure = !_isEditConfirmObsecure;
    update();
  }

  TextEditingController editFullNameController = TextEditingController();
  TextEditingController editPhoneNumberController = TextEditingController();
  XFile? editProfileImage;

  TextEditingController get geteditFullNameController => editFullNameController;
  set setEditFullName(String fullName) {
    editFullNameController.text = fullName;
    update();
  }

  TextEditingController get geteditPhoneController => editPhoneNumberController;
  set setEditPhoneNumber(String fullName) {
    editPhoneNumberController.text = fullName;
    update();
  }

  bool _isUserProfileLoading = false;
  bool get isUserProfileLoading => _isUserProfileLoading;
  set setisUserProfileLoading(bool loading) {
    _isUserProfileLoading = loading;
    update();
  }

  set setEditProfileImage(XFile? image) {
    editProfileImage = image;
    update();
  }

  Future<void> getUserProfile(
      {required AuthApiRepository getUserRepository}) async {
    setisUserProfileLoading = true;
    await getUserRepository.getProfileDetails().then((value) async {
      final data =
          Data(token: SessionController().userModel.token, userDetail: value);
      await SessionController().updateUser(data);
      await SessionController().getUserPrefrences();
      setisUserProfileLoading = false;
    }).onError((error, _) {
      BotToast.showText(text: error.toString());
      setisUserProfileLoading = false;
    });
  }

  bool _isUserUpdateProfile = false;
  bool get isUserUpdateProfile => _isUserUpdateProfile;
  set setUserUpdateProfile(bool loading) {
    _isUserUpdateProfile = loading;
    update();
  }

  Future<void> updateProfile(
      {required AuthApiRepository getUserUpdateRepository}) async {
    // Check if name or phone number changed
    bool isNameChanged = editFullNameController.text !=
        SessionController().userModel.userDetail!.fullName;

    bool isPhoneChanged = editPhoneNumberController.text !=
        SessionController().userModel.userDetail!.phoneNumber;

    // Check if image is changed
    bool isImageChanged = editProfileImage != null;

    // If nothing changed, show toast and return
    if (!isNameChanged && !isPhoneChanged && !isImageChanged) {
      BotToast.showText(text: "Nothing Changed!");
      return;
    }

    setUserUpdateProfile = true;
    final Map<String, dynamic> body = {
      "phone_number": editPhoneNumberController.text,
      "full_name": editFullNameController.text
    };

    await getUserUpdateRepository
        .updateUserProfileData(
            fields: body,
            file:
                editProfileImage != null ? File(editProfileImage!.path) : null)
        .then((data) async {
      setEditProfileImage = null;
      Data previoususerModel =
          Data(token: SessionController().userModel.token, userDetail: data);
      await SessionController().saveUserPrefrence(previoususerModel);
      await SessionController().getUserPrefrences();
      Get.back();
      BotToast.showText(text: "Profile Updated!");
      setUserUpdateProfile = false;
    }).onError((error, _) {
      setUserUpdateProfile = false;
    });
  }

// ********************************** Get User Profile & Edit Screen End **********************************

  // Todo Forgot
  bool _isNewPasswordObsecure = false;
  bool get isNewPasswordObsecure => _isNewPasswordObsecure;
  setNewPasswordObsecure() {
    _isNewPasswordObsecure = !_isNewPasswordObsecure;
    update();
  }

  bool _isConfirmPasswordObsecure = false;
  bool get isConfirmPasswordObsecure => _isConfirmPasswordObsecure;
  setConfirmPasswordObsecure() {
    _isConfirmPasswordObsecure = !_isConfirmPasswordObsecure;
    update();
  }

//  Todo Create Circle Method
  GoogleMapController? googleMapController;
  double? longitude, latitude;
  final Set<Marker> markers = {};

  Future<void> getCurrentLcoation({bool isFromHomeScreen = false}) async {
    LocationData locationResult = await Location.instance.getLocation();
    longitude = locationResult.longitude ?? 0.0;
    latitude = locationResult.latitude ?? 0;
    if (googleMapController != null) {
      googleMapController!
          .animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
        target: LatLng(latitude!, longitude!),
        zoom: 17,
      )));
      if (isFromHomeScreen) {
        markers.add(Marker(
            markerId: const MarkerId("1"),
            icon: await const TextOnImageOne()
                .toBitmapDescriptor(imageSize: const Size(400, 400)),
            anchor: const Offset(0.5, 0.5),
            position: LatLng(latitude!, longitude!)));
      }
    }
    update();
  }

  bool _enabledAutoCheckInForThisLocation = false;
  bool get enabledAutoCheckInForThisLocation =>
      _enabledAutoCheckInForThisLocation;

  set setEnabledAutoCheckInForThisLocation(
      bool enabledAutoCheckInForThisLocation) {
    _enabledAutoCheckInForThisLocation = enabledAutoCheckInForThisLocation;
    update();
  }

// ********************************** Geo-Fencing Start **********************************

  GeoFencing _geoFencing = GeoFencing.enter;
  GeoFencing get geoFencing => _geoFencing;
  set setgGeoFencing(GeoFencing geoFencing) {
    _geoFencing = geoFencing;
    update();
  }

  bool _getGeoFencingLoading = false;
  bool get getGeoFencingLoading => _getGeoFencingLoading;
  set setGeoFencingLoading(bool loading) {
    _getGeoFencingLoading = loading;
    update();
  }

  List<circle.Data> getGeoFencingList = [];
  String? selectedGeoFencingData;
  int? selectedGeoFencingId;

  set setSelectedGeoFencingId(int id) {
    selectedGeoFencingId = id;
    update();
  }

  set setSelectedGeoFencingData(String? data) {
    selectedGeoFencingData = data;
    update();
  }

  String? geoFencingAddress;
  set setgeoFencingAddress(String? geoFencingAddress) {
    this.geoFencingAddress = geoFencingAddress;
    update();
  }

  LatLng? geoFencingTypeLatLng;
  set setgeoFencingTypeLatLng(LatLng? latlng) {
    geoFencingTypeLatLng = latlng;
    update();
  }

  double? geoFencingTypeRadius;
  set setGeoFencingTypeRadius(double radius) {
    geoFencingTypeRadius = radius;
    update();
  }

  TextEditingController geoFencingNameController = TextEditingController();
  GlobalKey<FormState> geoFencingData = GlobalKey<FormState>();

  Future getGeoFencing({required HomeApiRepository homeHttpRepository}) async {
    setGeoFencingLoading = true;
    await homeHttpRepository.getGeoFencing().then((data) {
      getGeoFencingList.clear();
      getGeoFencingList.addAll(data.data!);
      setGeoFencingLoading = false;
    }).onError((error, _) {
      setGeoFencingLoading = false;
    });
  }

  bool _createGeoFencingLoading = false;
  bool get createGeoFencingLoading => _createGeoFencingLoading;
  set setCreateGeoFencingLoading(bool loading) {
    _createGeoFencingLoading = loading;
    update();
  }

  Future createGeoFencing(
      {required HomeApiRepository homeHttpRepository}) async {
    setCreateGeoFencingLoading = true;
    final Map<String, dynamic> data = {
      "name": geoFencingNameController.text,
      "geofencing_id": selectedGeoFencingId,
      "location": geoFencingAddress,
      "lat": geoFencingTypeLatLng!.latitude,
      "long": geoFencingTypeLatLng!.longitude,
      "radius": geoFencingTypeRadius,
      "alert_type": geoFencing == GeoFencing.exit ? "exit" : "enter",
      "auto_check_in": false
    };

    await homeHttpRepository.createGeoFencing(data).then((data) {
      setCreateGeoFencingLoading = false;
      Get.offAllNamed(Routes.entryPointScreen);
      BotToast.showText(text: "Geo-Fencing Has Been Created!");
    }).onError(
      (error, _) {
        setCreateGeoFencingLoading = false;
        BotToast.showText(text: error.toString());
      },
    );
  }

// ********************************** Geo-Fencing End **********************************

// Todo Subscription
  SubscriptionEnum _subscriptionEnum = SubscriptionEnum.monthly;
  SubscriptionEnum get subscriptionEnum => _subscriptionEnum;
  set setSubscriptionFencing(SubscriptionEnum subscriptionEnum) {
    _subscriptionEnum = subscriptionEnum;
    update();
  }

// Todo Payment

  List<PaymentModel> paymentModel = [
    PaymentModel(
        image: ImageString.googlePayImage,
        paymentEnum: PaymentEnum.googlePay,
        title: "Google Pay"),
    PaymentModel(
        image: ImageString.applePayImage,
        paymentEnum: PaymentEnum.applePay,
        title: "Apple Pay"),
    PaymentModel(
        image: ImageString.payPalImage,
        paymentEnum: PaymentEnum.paypal,
        title: "Pay Pal"),
    PaymentModel(
        image: ImageString.materCardImage,
        paymentEnum: PaymentEnum.mastercard,
        title: "**** **** **** 0000"),
  ];

  PaymentEnum _paymentEnum = PaymentEnum.googlePay;
  PaymentEnum get paymentEnum => _paymentEnum;
  set setPaymentEnum(PaymentEnum paymentEnum) {
    _paymentEnum = paymentEnum;
    update();
  }

  // Todo History Screen
  HistoryEnum _historyEnum = HistoryEnum.currentRequest;
  HistoryEnum get historyEnum => _historyEnum;
  bool get isCurrentHistory => historyEnum == HistoryEnum.currentRequest;
  set setHistoryEnum(HistoryEnum historyEnum) {
    _historyEnum = historyEnum;
    update();
  }

  // Todo Entry Point Screen
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  EntryPointEnum _entryPointEnum = EntryPointEnum.home;
  EntryPointEnum get getEntryPointEnum => _entryPointEnum;
  setEntryPointEnum(EntryPointEnum entryPointEnum) {
    _entryPointEnum = entryPointEnum;
    update();
  }

// ********************************** Home Start **********************************

  bool showMarkDropDown = false;
  setMarkDown() {
    showMarkDropDown = !showMarkDropDown;
    update();
  }

  DraggableMode _draggableMode = DraggableMode.recentActivity;
  DraggableMode get draggableMode => _draggableMode;
  set setDraggableMode(DraggableMode draggaleMode) {
    _draggableMode = draggaleMode;
    update();
  }

  bool get isRecentActivity => _draggableMode == DraggableMode.recentActivity;

  bool isProfile = false;
  DraggableScrollableController draggableScrollableController =
      DraggableScrollableController();
  set setIsProfile(bool profile) {
    isProfile = profile;
    update();
    if (!isProfile) {
      Future.delayed(const Duration(milliseconds: 200), () {
        draggableScrollableController.animateTo(0.29,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut);
      });
      update();
    }
  }

  bool getEmergencyModeDisasterLoading = false;
  set setEmergencyModeDisasterLoading(bool loading) {
    getEmergencyModeDisasterLoading = loading;
    update();
  }

  List<circle.Data> getNaturalDisaster = [];
  List<bool> getNaturalDisasterBool = [];
  circle.Data? selectedDesaster;

  Future<void> getEmergencyDisaster(
      {required HomeApiRepository homeApiRepository}) async {
    setEmergencyModeDisasterLoading = true;
    await homeApiRepository.getEmergencyModeDisasters().then((value) {
      setEmergencyModeDisasterLoading = false;
      getNaturalDisaster.clear();
      getNaturalDisaster.addAll(value.data!);
      getNaturalDisasterBool = List.filled(getNaturalDisaster.length, false);
    }).onError((error, _) {
      setEmergencyModeDisasterLoading = false;
    });
  }

  get_circles.GetCircles? getAllCirclesData;
  bool _getAllCirclesLoading = false;
  bool get getAllCirclesLoading => _getAllCirclesLoading;
  set setAllCirclesLoading(bool loading) {
    _getAllCirclesLoading = loading;
    update();
  }

  Future<void> getAllCirclesListApi(
      {required HomeApiRepository homeApiRepository}) async {
    setAllCirclesLoading = true;
    await homeApiRepository.getCircles().then((data) {
      setAllCirclesLoading = false;
      getAllCirclesData = data;
      update();
    }).onError((error, _) {
      BotToast.showText(text: error.toString());
      setAllCirclesLoading = false;
    });
  }

// ********************************** Home End **********************************

// ********************************** Drawer Start **********************************

  bool isCheckInLoading = false;
  bool getNewCheckIn = false;

  set setNewCheckInLoading(bool loading) {
    getNewCheckIn = loading;
    update();
  }

  set setIsCheckInLoading(bool loading) {
    isCheckInLoading = loading;
    update();
  }

  check_in.CheckInManagementModel? checkInManagementModel;
  List<bool> checkInManagementListofBool = [];
  Future<void> getCheckInManagement(
      {required HomeApiRepository homeApiRepository, String? fullUrl}) async {
    setIsCheckInLoading = true;

    await homeApiRepository.getCheckInMangement(fullUrl).then((value) {
      if (fullUrl == null) {
        checkInManagementModel = value;
        checkInManagementListofBool =
            List.filled(value.data!.results!.length, false);
        setNewCheckInLoading = false;
      } else {
        checkInManagementModel!.data!.results!.addAll(value.data!.results!);
        checkInManagementModel!.data!.links!.next = value.data!.links!.next;
        checkInManagementListofBool
            .addAll(List.filled(value.data!.results!.length, false));
        setNewCheckInLoading = false;
      }
      setIsCheckInLoading = false;
    }).onError((error, _) {
      setIsCheckInLoading = false;
      setNewCheckInLoading = false;
      BotToast.showText(text: error.toString());
    });
  }

  String? currentGeoFencingName;
  String? currentGeoFencingAddress;
  double? currentgeoFencingRadius;
  int? selectedUpdatedGeoFencingId;
  bool? selectedGeoFencingBool;
  TextEditingController curentgeoFencingNameController =
      TextEditingController();
  TextEditingController curentgeoFencingLocationController =
      TextEditingController();

  set setCurrentGeoFencingName(String name) {
    curentgeoFencingNameController.text = name;
    currentGeoFencingName = name;
    update();
  }

  set setCurrentGeoFencingAddress(String address) {
    currentGeoFencingAddress = address;
    curentgeoFencingLocationController.text = address;
    update();
  }

  set setCurrentGeoFencingRadius(double radius) {
    currentgeoFencingRadius = radius;
    update();
  }

  set setselectedGeoFencingBool(bool value) {
    selectedGeoFencingBool = value;
    update();
  }

  updateGeoFencingValue(String name, String location, double radius,
      int geoFencingId, bool value) {
    setselectedGeoFencingBool = value;
    selectedUpdatedGeoFencingId = geoFencingId;
    setCurrentGeoFencingAddress = location;
    setCurrentGeoFencingName = name;
    setCurrentGeoFencingRadius = radius;
  }

  bool isCheckInUpdateLoading = false;
  set setIsCheckInUpdateLoading(bool loading) {
    isCheckInUpdateLoading = loading;
    update();
  }

  Future<void> updateCheckInManagment({
    required HomeApiRepository homeApiRepository,
  }) async {
    geo_coding.Location location =
        await Utils.getLocationFromAddress(currentGeoFencingAddress!);

    setIsCheckInUpdateLoading = true;

    final body = {
      "name": currentGeoFencingName,
      // "geofencing_id": 5,
      "location": currentGeoFencingAddress,
      "lat": location.latitude,
      "long": location.longitude,
      "radius": currentgeoFencingRadius,
      // "alert_type": "exit",
      "auto_check_in": selectedGeoFencingBool,
      "user_geofencing_id": selectedUpdatedGeoFencingId
    };
    setIsCheckInUpdateLoading = false;
    // await homeApiRepository.updateCheckInManagement(body).then((data) async {
    //   setIsCheckInUpdateLoading = false;
    //   await getCheckInManagement(homeApiRepository: getIt());
    //   Get.back();
    //   BotToast.showText(text: "Geo-Fencing Has Been Updated!");
    // }).onError((error, _) {
    //   setIsCheckInUpdateLoading = false;
    // });
    if (kDebugMode) {
      print(body);
    }
  }

  bool _isAutoCheckInLoading = false;
  bool get isAutoCheckInLoading => _isAutoCheckInLoading;
  set setIsAutoCheckInLoading(bool loading) {
    _isAutoCheckInLoading = loading;
    update();
  }

  Future<void> autoCheckInUpdate(
      {required HomeApiRepository homeApiRepository,
      required bool isSwitch,
      required int id}) async {
    setIsAutoCheckInLoading = true;
    final body = {"geofencing_id": id, "auto_check_in": isSwitch};
    await homeApiRepository.autoCheckInUpdate(body).then((value) {
      setIsAutoCheckInLoading = false;
    }).onError((error, _) {
      BotToast.showText(text: error.toString());
      setIsAutoCheckInLoading = false;
    });
  }

  bool isCheckInDeleteLoading = false;
  set setIsCheckInDeleteLoading(bool loading) {
    isCheckInDeleteLoading = loading;
    update();
  }

  Future<void> deleteCheckInManagment(
      {required HomeApiRepository homeApiRepository,
      required int geoFencingId}) async {
    setIsCheckInDeleteLoading = true;
    final body = {"user_geofencing_id": geoFencingId};
    await homeApiRepository.deleteCheckInManagement(body).then((value) async {
      setIsCheckInDeleteLoading = false;
      await getCheckInManagement(homeApiRepository: getIt());
      BotToast.showText(text: "Geo-Fencing Has Been Delete!");
    }).onError((error, _) {
      setIsCheckInDeleteLoading = false;
    });
  }

// ********************************** Drawer End **********************************

// ********************************** SOS Start **********************************

  get_circles.Results? _selectedCircleData;
  get_circles.Results? get selectedCircleData => _selectedCircleData;
  set setSelectedCircleData(get_circles.Results? data) {
    _selectedCircleData = data;
    update();
  }

  TextEditingController sosAlertController = TextEditingController();
  TextEditingController sosAlertAdditionalMessageController =
      TextEditingController();
  DateTime? selectedDateTime;

  set setSelectedDateTime(DateTime? dateTime) {
    selectedDateTime = dateTime;
    update();
  }

  bool sosAlertLoading = false;
  set setSosAlertLoading(bool loading) {
    sosAlertLoading = loading;
    update();
  }

  Future<void> createSosAlert({
    required HomeApiRepository homeApiRepository,
  }) async {
    setSosAlertLoading = true;

    geo_coding.Location location =
        await Utils.getLocationFromAddress(sosAlertController.text);

    final body = {
      "circle_id": selectedCircleData!.id,
      "crisis_id": selectedDesaster!.id,
      "location": sosAlertController.text,
      "lat": location.latitude,
      "long": location.longitude,
      "message": sosAlertAdditionalMessageController.text,
      "alert_date_time":
          selectedDateTime!.toIso8601String() // "2025-02-18T12:00:00"
    };
    await homeApiRepository.createSosAlert(body).then((value) {
      setSosAlertLoading = false;
      sendSosAlertDialog().then((value) {
        if (value == true) {
          // Do Whatever you want
          sosAlertController.clear();
          setSelectedDateTime = null;
          Get.back();
          BotToast.showText(text: "Sos Created!");
        }
      });
    }).onError((error, _) {
      setSosAlertLoading = false;
      BotToast.showText(text: error.toString());
    });
  }
// ********************************** SOS END **********************************

// ********************************** Edit Circle Name Start  **********************************
  String? selectedValue;

  set setSelectedValue(String value) {
    selectedValue = value;
    update();
  }

  final TextEditingController editCircleNameController =
      TextEditingController();

  bool updateCircleNameLoading = false;
  set setupdateCircleNameLoading(bool loading) {
    updateCircleNameLoading = loading;
    update();
  }

  Future<void> updateEditCircleName(
      {required HomeApiRepository homeApiRepository}) async {
    setupdateCircleNameLoading = true;
    final body = {
      "role_circle_id": selectedCircleData!.roleCircleId,
      "name": editCircleNameController.text,
      "circle_id": selectedCircleData!.id,
    };

    await homeApiRepository.updateEditCircleName(body).then((value) async {
      await getAllCirclesListApi(homeApiRepository: getIt()).then((_) {
        setupdateCircleNameLoading = false;
        BotToast.showText(text: "Circle Name Updated!");
        Get.back();
        if (getAllCirclesData != null) {
          setSelectedValue = getAllCirclesData!.data!.results!.first.name!;
          setSelectedCircleData = getAllCirclesData!.data!.results!.first;
        }
      });
    }).onError((error, _) {
      setupdateCircleNameLoading = false;
    });
  }

// ********************************** Edit Circle Name End  **********************************

// **********************************  Leave Circle Start  **********************************

  bool leaveCircleLoading = false;
  set setLeaveCircleLoading(bool loading) {
    leaveCircleLoading = loading;
    update();
  }

  Future<void> leaveCircleApi(
      {required HomeApiRepository homeApiRepository,
      required int circleId}) async {
    setLeaveCircleLoading = true;
    final body = {"circle_id": circleId};

    await homeApiRepository.leaveCircle(body).then((value) {
      setLeaveCircleLoading = false;
      BotToast.showText(text: "Circle Leave");
    }).onError((error, _) {
      setLeaveCircleLoading = false;
      BotToast.showText(text: error.toString());
    });
  }

// **********************************  Leave Circle End  **********************************
}

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
