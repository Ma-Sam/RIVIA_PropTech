import 'package:get/get.dart';


class BookingController extends GetxController {

  // عدد الضيوف
  var guests = "1".obs;

  // التواريخ
  var checkInOut = "Sep 18, 2025 - Sep 20, 2025".obs;

  // معلومات الدفع
  var cardNumber = "".obs;
  var expiryDate = "".obs;
  var cvv = "".obs;
  var cardHolder = "".obs;
  var address = "".obs;
  var city = "".obs;
  var postalCode = "".obs;

  // حساب التكلفة
  double get roomPrice => 200.0;
  double get cleaningFee => 25.0;
  double get serviceFee => 15.0;
  double get total => roomPrice + cleaningFee + serviceFee;
}
