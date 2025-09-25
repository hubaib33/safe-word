import 'package:safe_word/core/enums/enums.dart';

class PaymentModel {
  String title, image;
  PaymentEnum paymentEnum;

  PaymentModel(
      {required this.image, required this.paymentEnum, required this.title});
}
