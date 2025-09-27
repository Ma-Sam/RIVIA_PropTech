import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/view/component/booking_card.dart';
import 'package:real_estate_app/view/component/section_container.dart';
import 'package:real_estate_app/view/component/stautes_button.dart';

class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(
          "تفاصيل الملف الشخصي",
          style: GoogleFonts.cairo(color: Colors.white),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          SectionContainer(
            title: "الملف الشخصي",
            child: ListTile(
              title: Text("أحمد المحمد", style: GoogleFonts.cairo()),
              subtitle: Text("ahmad.almohammad@example.com",
                  style: GoogleFonts.cairo()),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("تعديل", style: GoogleFonts.cairo()),
              ),
            ),
          ),

          SectionContainer(
            title: "عقاراتي",
            child: Column(
              children: const [
                PropertyCard(
                  title: "شقة فاخرة بإطلالة بحرية",
                  status: "نشط",
                  imagePath: "assets/images/Selection (2).png",
                ),
                PropertyCard(
                  title: "منزل عائلي مريح في الضواحي",
                  status: "مسودة",
                  imagePath: "assets/images/Selection (4).png",
                ),
                PropertyCard(
                  title: "استوديو حديث في وسط المدينة",
                  status: "نشط",
                  imagePath: "assets/images/Selection (3).png",
                ),
              ],
            ),
          ),

          SectionContainer(
            title: "حجوزاتي",
            child: Column(
              children: const [
                BookingCard(
                  title: "شقة فاخرة بإطلالة بحرية",
                  status: "مؤكدة",
                  date: "25-30 يوليو 2024",
                  imagePath: "assets/images/Selection (5).png",
                ),
                BookingCard(
                  title: "منزل عائلي مريح في الضواحي",
                  status: "قيد الانتظار",
                  date: "10-15 أغسطس 2024",
                  imagePath: "assets/images/Selection (6).png",
                ),
              ],
            ),
          ),

          SectionContainer(
            title: "التقييمات والمراجعات",
            subtitle: "⭐ 4.8 من 120 مراجعة",
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("فاطمة الزهراء", style: GoogleFonts.cairo()),
                const SizedBox(height: 4),
                Text("إقامة رائعة! المضيف كان ودوداً والمكان نظيف.",
                    style: GoogleFonts.cairo()),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {},
                    child: Text("عرض الكل", style: GoogleFonts.cairo()),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class PropertyCard extends StatelessWidget {
  final String title;
  final String status;
  final String imagePath;

  const PropertyCard({
    super.key,
    required this.title,
    required this.status,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(imagePath,
                  width: 80, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.cairo(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: StatusButton(text: status, type: status),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}