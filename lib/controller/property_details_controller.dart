import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class PropertyDetailsController extends GetxController {
  var currentImageIndex = 0.obs;
  var images = <String>[].obs;

Future<void> openWhatsApp(String phone, {String countryCode = "963"}) async {
    final String message = Uri.encodeComponent("مرحباً، أود الاستفسار عن العقار المعروض.");
    final String url = "https://wa.me/$countryCode$phone?text=$message"; 

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        "خطأ",
        "لا يمكن فتح واتساب حالياً",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.2),
        colorText: Colors.red,
      );
    }
  }

}
