import 'dart:io'; // ✅ مهم
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditePropretyController extends GetxController {
  // الحقول النصية
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();
  var priceController = TextEditingController();
  var addressController = TextEditingController();

  // عدد الغرف والحمامات
  var bedrooms = 0.obs;
  var bathrooms = 0.obs;

  // وسائل الراحة
  var wifi = false.obs;
  var ac = false.obs;
  var parking = false.obs;
  var tv = false.obs;
  var pool = false.obs;
  var kitchen = false.obs;
  var washingMachine = false.obs;

  // الصور (File بدل String)
  var images = <File>[].obs;

  void addImage(File file) {
    images.add(file);
  }

  void removeImage(int index) {
    images.removeAt(index);
  }
}
