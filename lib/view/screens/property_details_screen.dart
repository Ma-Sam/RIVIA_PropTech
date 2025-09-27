import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/controller/property_details_controller.dart';
import 'package:real_estate_app/model/prperty_model.dart';

class PropertyDetailsPage extends StatelessWidget {
  final Property property;
  final PropertyDetailsController controller = Get.put(
    PropertyDetailsController(),
  );

  PropertyDetailsPage({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    controller.images.value = property.images;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text(
            "تفاصيل العقار",
            style: GoogleFonts.cairo(color: Colors.white),
          ),
          centerTitle: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30), // نصف قطر الانحناء
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// صورة العقار الرئيسية
              Obx(
                () => ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      controller.images[controller.currentImageIndex.value],
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              /// صور مصغرة
              Obx(
                () => SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.images.length,
                    itemBuilder: (context, index) {
                      final img = controller.images[index];
                      return GestureDetector(
                        onTap: () {
                          controller.currentImageIndex.value = index;
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: controller.currentImageIndex.value == index
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              img,
                              width: 100,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              _buildPriceAndBooking(property),
              _buildSection(
                title: property.title,
                child: Row(
                  children: [
                    _buildFeature(Icons.bathtub, property.bathrooms.toString()),
                    _buildFeature(
                      Icons.architecture_sharp,
                      property.area.toString(),
                    ),
                    _buildFeature(
                      Icons.bedroom_parent,
                      property.rooms.toString(),
                    ),
                  ],
                ),
              ),
              _buildSection(
                title: "الوصف",
                child: Text(
                  property.description,
                  style: GoogleFonts.cairo(fontSize: 14),
                ),
              ),
              _buildSection(
                title: "الميزات الأساسية",
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _buildFeature(Icons.wifi, "واي فاي مجاني"),
                    _buildFeature(Icons.ac_unit, "تكييف هواء"),
                    _buildFeature(Icons.car_rental, "موقف سيارات مجاني"),
                    _buildFeature(Icons.tv, "تلفزيون ذكي"),
                    _buildFeature(Icons.pool, "حديقة خاصة"),
                    _buildFeature(Icons.local_dining, "آلة قهوة"),
                    _buildFeature(Icons.kitchen, "مطبخ مجهز بالكامل"),
                    _buildFeature(Icons.local_laundry_service, "خدمة غسيل"),
                  ],
                ),
              ),
              _buildSection(
                title: "الموقع",
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/images/location.png", // ضع صورة الخريطة أو GoogleMap
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              _buildSection(
                title: "تعليقات الزوار",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "لا توجد تعليقات حتى الآن.",
                      style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                      
                      },
                      child: Text("أضف تعليقًا", style: GoogleFonts.cairo()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceAndBooking(Property property) {
    return Container(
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
            "${property.price} د.ع / الليلة",
            style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Get.toNamed("/payment");
                  },
                  child: Text("احجز الآن", style: GoogleFonts.cairo()),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                ),
                onPressed: () {
                  controller.openWhatsApp("980150064");
                },
                child: Text(
                  "تواصل مع المالك",
                  style: GoogleFonts.cairo(color: Colors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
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
            title,
            style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          child,
        ],
      ),
    );
  }

  /// ويدجت ميزة
  Widget _buildFeature(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.cairo(fontSize: 14)),
      ],
    );
  }
}
