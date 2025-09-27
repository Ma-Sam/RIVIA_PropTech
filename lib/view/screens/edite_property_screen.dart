import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/controller/edite_proprety_controller.dart';
import 'package:real_estate_app/view/component/section_container.dart';

class EditPropertyPage extends StatelessWidget {
  final EditePropretyController controller = Get.put(EditePropretyController());

  final Color primaryBlue = const Color(0xFF3C83F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryBlue,
        title: Text(
          "أضافة عقار ",
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🟦 تفاصيل العقار الأساسية
            SectionContainer(
              title: "تفاصيل العقار الأساسية",
              subtitle: "عدل اسم العقار , وصفه او سعره اليومي",
              color: primaryBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildLabel("عنوان العقار"),
                  TextField(
                    controller: controller.titleController,
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("شقة فاخرة مطلة على البحر"),
                  ),
                  SizedBox(height: 15),
                  _buildLabel("وصف العقار"),
                  TextField(
                    controller: controller.descriptionController,
                    maxLines: 3,
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("وصف العقار"),
                  ),
                  SizedBox(height: 15),
                  _buildLabel("السعر الليلي"),
                  TextField(
                    controller: controller.priceController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("500 (ل.س)"),
                  ),
                ],
              ),
            ),

            // 🟦 تفاصيل الموقع
            SectionContainer(
              title: "تفاصيل الموقع",
              subtitle: "حدد موقع عقارك على الخريطة",
              color: primaryBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildLabel("العنوان"),
                  TextField(
                    controller: controller.addressController,
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("أدخل العنوان"),
                  ),
                  SizedBox(height: 15),
                  _buildLabel("المنطقة / الدولة"),
                  TextField(
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("أدخل المنطقة أو الدولة"),
                  ),
                  SizedBox(height: 15),
                  _buildLabel("المدينة"),
                  TextField(
                    textAlign: TextAlign.right,
                    decoration: _inputDecoration("أدخل المدينة"),
                  ),
                ],
              ),
            ),

            // 🟦 وسائل الراحة (مع الغرف)
            SectionContainer(
              title: "ميزات و وسائل الراحة",
              subtitle: "حدد عدد الغرف و الحمامات و وسائل الراحة",
              color: primaryBlue,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            _buildLabel("عدد الغرف"),
                            Obx(
                              () => TextFormField(
                                initialValue: controller.bedrooms.value
                                    .toString(),
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.right,
                                decoration: _inputDecoration("عدد غرف النوم"),
                                onChanged: (val) => controller.bedrooms.value =
                                    int.tryParse(val) ?? 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [
                            _buildLabel("عدد الحمامات"),
                            Obx(
                              () => TextFormField(
                                initialValue: controller.bathrooms.value
                                    .toString(),
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.right,
                                decoration: _inputDecoration("عدد الحمامات"),
                                onChanged: (val) => controller.bathrooms.value =
                                    int.tryParse(val) ?? 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  Obx(
                    () => Column(
                      children: [
                        CheckboxListTile(
                          title: Text(
                            "واي فاي",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.wifi.value,
                          onChanged: (val) => controller.wifi.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "تكييف",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.ac.value,
                          onChanged: (val) => controller.ac.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "موقف سيارات",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.parking.value,
                          onChanged: (val) => controller.parking.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "تلفاز",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.tv.value,
                          onChanged: (val) => controller.tv.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "مسبح",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.pool.value,
                          onChanged: (val) => controller.pool.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "مطبخ مجهز",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.kitchen.value,
                          onChanged: (val) => controller.kitchen.value = val!,
                        ),
                        CheckboxListTile(
                          title: Text(
                            "غسالة ملابس",
                            style: GoogleFonts.cairo(fontSize: 14),
                          ),
                          value: controller.washingMachine.value,
                          onChanged: (val) =>
                              controller.washingMachine.value = val!,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🟦 صور العقار
            SectionContainer(
              title: "صور العقار",
              subtitle:
                  "حمل صور للعقار ويجب ان تكون الصورة الاولى هي الصور الرئيسية",
              color: primaryBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Obx(
                    () => GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.images.length + 1, // +1 للزر
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemBuilder: (context, index) {
                        // ✅ المربع الخاص بالزر +
                        if (index == controller.images.length) {
                          return GestureDetector(
                            onTap: () async {
                              final pickedFile = await ImagePicker().pickImage(
                                source: ImageSource.gallery,
                              );
                              if (pickedFile != null) {
                                controller.images.add(File(pickedFile.path));
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.add,
                                  size: 50,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),
                          );
                        }

                        // ✅ عرض الصور المختارة
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            controller.images[index],
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  OutlinedButton(
                      
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      
                    ),
                    elevation: 5,
                  ),
                    onPressed: () {
                      Get.toNamed("/uploadpage");
                    },
                    child: Text(
                      "لتحميل صور الجولة",
                      style: GoogleFonts.cairo(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            SectionContainer(
              title: "معلومات الاتصال و القواعد",
              subtitle: "حدد علومات الاتصال الخاصة بك و قواعد العقار",
              color: primaryBlue,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            _buildLabel("رقم هاتف الاتصال"),
                            TextField(
                              textAlign: TextAlign.right,
                              decoration: _inputDecoration("098877....."),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [
                            _buildLabel("اسم جهة الاتصال"),
                            TextField(
                              textAlign: TextAlign.right,
                              decoration: _inputDecoration("احمد"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    padding: EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    Get.defaultDialog(
                      title: "شكراً لك 🙏",
                      titleStyle: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: primaryBlue,
                      ),
                      middleText:
                          "شكراً لك على مشاركة المعلومات\nسيتم النظر إليها ومراسلتك قريباً",
                      middleTextStyle: GoogleFonts.cairo(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      radius: 20,
                      confirm: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.back(); // إغلاق الرسالة
                        },
                        child: Text(
                          "حسناً",
                          style: GoogleFonts.cairo(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "حفظ",
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                OutlinedButton(
                  
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      
                    ),
                    elevation: 5,
                  ),
                  onPressed: () {},
                  child: Text(
                    "الغاء",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🟦 دالة لتوحيد نصوص العناوين
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
      child: Text(
        text,
        style: GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w500),
        textAlign: TextAlign.right,
      ),
    );
  }

  // 🟦 دالة لتوحيد تصميم الحقول
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      border: OutlineInputBorder(),
      hintText: hint,
      hintStyle: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
    );
  }
}
