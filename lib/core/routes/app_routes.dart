import 'package:safe_word/core/components/place_picker_component.dart';

import 'routes.dart';

class AppRoutes {
  AppRoutes._();
  static const intialScreen = Routes.splashScreen;

  static final routes = [
    GetPage(name: intialScreen, page: () => const SplashScreen()),
    GetPage(
        name: Routes.onboardScreen,
        page: () => const OnboardScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.selectedScreen,
        page: () => const SelectedScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.loginScreen,
        page: () => const LoginScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.signUpScreen,
        page: () => const SignUpScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.verifcationScreen,
        page: () => const VerificationScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.phoneNumberScreen,
        page: () => const VerifiedPhoneNumber(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.createCircleScreen,
        page: () => const CreateCircleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.inviteMemberScreen,
        page: () => const InviteMemberScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.generateInviteLinkScreen,
        page: () => const GenerateInviteLinkScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(name: Routes.homeScreen, page: () => const HomeScreen(), bindings: [
      AuthBinding(),
    ]),
    GetPage(
        name: Routes.checkInScreen,
        page: () => const CheckInScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.setupAutoCheckScreen,
        page: () => const SetupAutoCheck(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.setRadiusScreen,
        page: () => const SetRadiusScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.setUpAutoCheckIns,
        page: () => const SetupAutoCheckIns(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.sosAlertScreen,
        page: () => const SosAlertScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.geoFencingScreen,
        page: () => const GeoFencingScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.geoFencingAddress,
        page: () => const GeoFencingAddressScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.geoFencingType,
        page: () => const GeoFencingTypeScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.geoFencingScreenTwo,
        page: () => const GeoFencingScreenTwo(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.geoFencingScreenTwo,
        page: () => const GeoFencingScreenTwo(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.subscriptionScreen,
        page: () => const SubscriptionScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.paymentScreen,
        page: () => const PaymentScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.paymentSuccessScreen,
        page: () => const PaymentSuccessfullyScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.premiumMemberShipScreen,
        page: () => const PremiumScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.circleManagementScreen,
        page: () => const CircleManagementScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.editCircleNameScreen,
        page: () => const EditCircleNameScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.editroleScreen,
        page: () => const EditRoleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.deleteCircleScreen,
        page: () => const DeleteCircleMemberScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.addCircleMemberScreen,
        page: () => const AddCircleMemberScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.addCircleMemberGenerateLink,
        page: () => const AddCircleMemberGenerateLinkScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.changeAdminStatus,
        page: () => const ChangeAdminStattusScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.notificationScreen,
        page: () => const NotificationScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.forgotPasswordScreen,
        page: () => const ForgotScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.forgotOtpScreen,
        page: () => const ForgotOtpVerificationScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.createNewPasswordScreen,
        page: () => const CreateNewPasswordScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.leaveCircleScreen,
        page: () => const LeaveCircleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.checkInManagement,
        page: () => const CheckInManagementScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.checkInMangementEditScreen,
        page: () => const CheckInManagementEditScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.historyScreen,
        page: () => const HistoryScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.privacyScreen,
        page: () => const PrivacyPolicyScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.termsAndCondtionScreen,
        page: () => const TermsAndConditionScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.entryPointScreen,
        page: () => const EntryPointScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.editProfileScreen,
        page: () => const EditProfileScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.joinACirlceScreen,
        page: () => const JoinACircleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.emergencyContactScreen,
        page: () => const EmergencyContactScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.addEmergencyContactScreen,
        page: () => const AddEmergencyContactScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.circleScreen,
        page: () => const CircleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.myRoleScreen,
        page: () => const MyRoleScreen(),
        bindings: [
          AuthBinding(),
        ]),
    GetPage(
        name: Routes.placePickerComponent,
        page: () => const SearchPlaceAPI(),
        bindings: [
          AuthBinding(),
        ]),
  ];
}
