import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:geocoding/geocoding.dart';

class Utils {
  static Future<DateTime?>? selectDateTime(BuildContext context) async {
    // Select Date
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: ThemeData(
              datePickerTheme: const DatePickerThemeData(
            backgroundColor: Colors.white,
          )),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return null; // If no date is selected, return
    TimeOfDay? pickedTime;
    if (context.mounted) {
      // Select Time
      pickedTime = await showTimePicker(
        builder: (context, child) {
          return Theme(
            data: ThemeData(
                timePickerTheme:
                    const TimePickerThemeData(backgroundColor: Colors.white)),
            child: child!,
          );
        },
        initialTime: TimeOfDay.fromDateTime(DateTime.now()),
        context: context,
      );
    }

    if (pickedTime == null) return null; // If no time is selected, return

    // Combine Date & Time
    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  static Future<Location> getLocationFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        return locations.first; // Return first matched location
      } else {
        throw Exception("No location found for this address");
      }
    } catch (e) {
      throw Exception("Error fetching location: $e");
    }
  }

  static String getFormattedDateTime(DateTime? selectedDateTime) {
    if (selectedDateTime == null) return "Select Date & Time";

    return DateFormat("hh : mm a / dd-MMM-yyyy").format(selectedDateTime);
  }

  // Todo Validate email
  static validateEmail(String? value) {
    String pattern =
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?)*$";
    RegExp regex = RegExp(pattern);
    if (value != null) {
      if (!regex.hasMatch(value)) {
        return "Enter a valid email address";
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  // Todo showCameraAndGalleryBottomSheet
  Future<XFile?> showCameraAndGalleryBottomSheet() async {
    Completer<XFile?> completer = Completer<XFile>();
    Get.bottomSheet(Container(
      decoration: BoxDecoration(
          color: DynamicColors.whiteColor,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(22.0), topRight: Radius.circular(22.0))),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              onTap: () async {
                Get.back();
                final image = await pickImage(ImageSource.gallery);
                completer.complete(image);
              },
              leading: Icon(
                Icons.photo_library,
                color: DynamicColors.primaryColor,
              ),
              title: Text(
                "Photo Library",
                style: outrequeMediumStyle(
                  color: DynamicColors.primaryColor,
                ),
              ),
            ),
            const Divider(
              color: Color(0xffbcbbbb),
              thickness: 0.4,
            ),
            ListTile(
              onTap: () async {
                Get.back();
                final image = await pickImage(ImageSource.camera);
                completer.complete(image);
              },
              leading: Icon(
                Icons.camera_alt,
                color: DynamicColors.primaryColor,
              ),
              title: Text(
                "Camera",
                style: outrequeMediumStyle(
                  color: DynamicColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    ));
    return completer.future;
  }

  // Todo Image Picker

  Future<XFile?> pickImage(ImageSource imagesource) async {
    final XFile? image = await ImagePicker().pickImage(source: imagesource);
    if (image != null) {
      final CroppedFile? croppedFile = await imageCropper(image);
      final compressImage = await imageCompress(File(croppedFile!.path));
      return compressImage;
    }
    return null;
  }

// Todo Image Compress

  Future<XFile> imageCompress(File? image) async {
    final bytes = await image!.readAsBytes();
    final kb = bytes.length / 1024;
    final mb = kb / 1024;

    if (kDebugMode) {
      print('original image size:$mb');
    }

    final dir = await path_provider.getTemporaryDirectory();
    final targetPath =
        '${dir.absolute.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    // converting original image to compress it
    final result = await FlutterImageCompress.compressAndGetFile(
      image.path,
      targetPath,
      minHeight: 1080, //you can play with this to reduce siz
      minWidth: 1080,
      quality: 90, // keep this high to get the original quality of image
    );

    final data = await result!.readAsBytes();
    final newKb = data.length / 1024;
    final newMb = newKb / 1024;

    if (kDebugMode) {
      print('compress image size:$newMb');
    }

    return result;
  }

  // Todo Image Cropper

  Future<CroppedFile?> imageCropper(XFile imageFile) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          toolbarColor: Colors.deepOrange,
          toolbarWidgetColor: Colors.white,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: 'Cropper',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(), // IMPORTANT: iOS supports only one custom aspect ratio in preset list
          ],
        ),
      ],
    );
    if (croppedFile != null) {
      return croppedFile;
    }
    return null;
  }

  static Future<void> onWillPop({
    required BuildContext context,
    required Widget title,
    required Widget content,
    List<Widget>? actions,
  }) async {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              backgroundColor: DynamicColors.whiteColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: title,
              content: content,
              actions: actions ??
                  <Widget>[
                    TextButton(
                      child: const Text(
                        "Yes",
                        style: TextStyle(color: Colors.red),
                      ),
                      onPressed: () {
                        SystemNavigator.pop();
                      },
                    ),
                    TextButton(
                      child: const Text(
                        "No",
                        style: TextStyle(color: Colors.blue),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
            ));
  }

  static Widget showCircularProgressIndicator([Color? color]) {
    return SpinKitChasingDots(
      color: color ?? DynamicColors.primaryColor,
    );
  }
}

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}
