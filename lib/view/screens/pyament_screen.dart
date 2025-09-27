import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/controller/payment_controller.dart';
import 'package:real_estate_app/controller/property_details_controller.dart';

class PaymentPage extends StatelessWidget {
  PaymentPage({super.key});

  final BookingController controller = Get.put(BookingController());

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.blueAccent,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          title: Text(
            "الحجز والدفع",
            style: GoogleFonts.cairo(color: Colors.white),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Get.back(),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.blue),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 5,
                        ),
                        onPressed: () {
                          final detailsController =
                              Get.find<PropertyDetailsController>();
                          detailsController.openWhatsApp("980150064");
                        },
                        child: Text(
                          "واتساب",
                          style: GoogleFonts.cairo(color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {},
                        child: Text("بطاقة ائتمان", style: GoogleFonts.cairo()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "تفاصيل الحجز",
                        style: GoogleFonts.cairo(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      Text(
                        "عدد الضيوف",
                        style: GoogleFonts.cairo(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Obx(
                        () => DropdownButtonFormField<String>(
                          value: controller.guests.value,
                          decoration: InputDecoration(
                            hintText: "عدد الضيوف",
                            hintStyle: GoogleFonts.cairo(color: Colors.grey),
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: "1",
                              child: Text("ضيف 1", style: GoogleFonts.cairo()),
                            ),
                            DropdownMenuItem(
                              value: "2",
                              child: Text("ضيف 2", style: GoogleFonts.cairo()),
                            ),
                            DropdownMenuItem(
                              value: "3",
                              child: Text("ضيف 3", style: GoogleFonts.cairo()),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) controller.guests.value = value;
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        " تاريخ الوصول والمغادرة",
                        style: GoogleFonts.cairo(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Obx(
                        () => TextFormField(
                          readOnly: true,
                          decoration: InputDecoration(
                            hintStyle: GoogleFonts.cairo(color: Colors.grey),
                            border: const OutlineInputBorder(),
                            hintText: controller.checkInOut.value,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "معلومات الدفع",
                        style: GoogleFonts.cairo(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Divider(),
                      const SizedBox(height: 12),
                      Text(
                        " رقم البطاقة",
                        style: GoogleFonts.cairo(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        decoration: InputDecoration(
                          hintText: "xxxx - xxxx - xxxx - xxxx",
                          hintStyle: GoogleFonts.cairo(color: Colors.grey),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (val) => controller.cardNumber.value = val,
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  " تاريخ الانتهاء  ",
                                  style: GoogleFonts.cairo(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "MM/YY",
                                    hintStyle: GoogleFonts.cairo(
                                      color: Colors.grey,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) =>
                                      controller.expiryDate.value = val,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  " CVV رمز ",
                                  style: GoogleFonts.cairo(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "123",
                                    hintStyle: GoogleFonts.cairo(
                                      color: Colors.grey,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) =>
                                      controller.cvv.value = val,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        " الاسم على البطاقة ",
                        style: GoogleFonts.cairo(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        decoration: InputDecoration(
                          hintText: "الاسم على البطاقة",
                          hintStyle: GoogleFonts.cairo(color: Colors.grey),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (val) => controller.cardHolder.value = val,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "عنوان الفاتورة ",
                        style: GoogleFonts.cairo(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        decoration: InputDecoration(
                          hintText: "عنوان الفاتورة",
                          hintStyle: GoogleFonts.cairo(color: Colors.grey),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (val) => controller.address.value = val,
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  " المدينة",
                                  style: GoogleFonts.cairo(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "المدينة",
                                    hintStyle: GoogleFonts.cairo(
                                      color: Colors.grey,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) =>
                                      controller.city.value = val,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "الرمز البريدي",
                                  style: GoogleFonts.cairo(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "الرمز البريدي",
                                    hintStyle: GoogleFonts.cairo(
                                      color: Colors.grey,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) =>
                                      controller.city.value = val,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "ملخص الحجز",
                        style: GoogleFonts.cairo(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "رس. 100.00 x 2 ليالي",
                            style: GoogleFonts.cairo(),
                          ),
                          Text(
                            "${controller.roomPrice} رس.",
                            style: GoogleFonts.cairo(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("رسوم التنظيف", style: GoogleFonts.cairo()),
                          Text(
                            "${controller.cleaningFee} رس.",
                            style: GoogleFonts.cairo(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("رسوم الخدمة", style: GoogleFonts.cairo()),
                          Text(
                            "${controller.serviceFee} رس.",
                            style: GoogleFonts.cairo(),
                          ),
                        ],
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "الإجمالي",
                            style: GoogleFonts.cairo(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "${controller.total} رس.",
                            style: GoogleFonts.cairo(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Get.snackbar(
                      "تم الحجز ✅",
                      "إجمالي الدفع: ${controller.total} رس.",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 85,
                    ),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  child: Text(
                    "تأكيد الحجز والدفع",
                    style: GoogleFonts.cairo(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
