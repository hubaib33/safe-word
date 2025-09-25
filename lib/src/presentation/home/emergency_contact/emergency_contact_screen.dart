import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

class EmergencyContactScreen extends StatefulWidget {
  const EmergencyContactScreen({super.key});

  @override
  State<EmergencyContactScreen> createState() => _EmergencyContactScreenState();
}

class _EmergencyContactScreenState extends State<EmergencyContactScreen>
    with SingleTickerProviderStateMixin, RouteAware {
  late AnimationController _animationController;
  late Animation<Offset> position;
  bool isReturningFromBack = false;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));

    position = Tween<Offset>(
      begin: isReturningFromBack ? const Offset(0, 3.0) : Offset.zero,
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
    if (Get.previousRoute == Routes.addEmergencyContactScreen) {
      _animationController.forward(
          from: 0.0); // Restart animation every time screen appears
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    super.dispose();
    routeObserver.unsubscribe(this);
    _animationController.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    setState(() {
      isReturningFromBack = true;
      position = Tween<Offset>(
        begin: const Offset(0, 3.0), // Start from bottom
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
    });
    _animationController.forward(from: 0.0); // Restart animation
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: const ContainerHeader(title: "Emergency Contact"),
          ),
          10.h.verticalSpace,
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SlideTransition(
                    position: position,
                    child: Text(
                      "Added Members",
                      style: outrequeBoldStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w700,
                        color: DynamicColors.whiteColor,
                      ),
                    ),
                  ),
                  10.h.verticalSpace,
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: DynamicColors.whiteColor,
                      borderRadius: BorderRadius.circular(21.r),
                    ),
                    child: Column(
                      children: [
                        const RowWidget(
                            title: "Brother", title2: "infoJohn@gmail.com"),
                        10.h.verticalSpace,
                        const RowWidget(
                            title: "Sisiter", title2: "infosara@gmail.com"),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ))
        ],
      )),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed(Routes.addEmergencyContactScreen);
          },
          backgroundColor: DynamicColors.greenColor,
          shape: const CircleBorder(),
          child: SvgPicture.asset(
            ImageString.plusImage,
          )),
    );
  }
}
