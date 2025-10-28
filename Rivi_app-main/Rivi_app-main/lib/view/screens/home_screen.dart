import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/controller/home_controller.dart';
import 'package:real_estate_app/view/component/appdrowr.dart';
import 'package:real_estate_app/view/component/proprty_card.dart';

class HomePage extends StatelessWidget {
  final PropertyController controller = Get.put(PropertyController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Image.asset("assets/images/logo.png"),
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: Colors.blue),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
        ],
      ),

      endDrawer: AppDrawer(),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "اكتشف منزل أحلامك مع سكن",
                  style: GoogleFonts.cairo(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "ابحث عن أفضل العروض من عقاراتنا المميزة",
                  style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),

            SizedBox(height: 16),

            TextField(
              decoration: InputDecoration(
                hintText: "ابحث عن منزل أو شقة",
                hintStyle: GoogleFonts.cairo(fontSize: 18),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 24),

            Center(
              child: Column(
                children: [
                  Text(
                    "عقارات مميزة",
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "اكتشف افضل العقارات لتناسب ذوقك الرفيع",
                    style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Obx(() {
              return GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.featuredProperties.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final property = controller.featuredProperties[index];
                  return PropertyCard(property: property);
                },
              );
            }),
            SizedBox(height: 30),

            Center(
              child: Column(
                children: [
                  Text(
                    "احدث العقارت",
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "احدث الاضافات إلى قائمتنا الواسعة من المنازل",
                    style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Obx(() {
              return GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.latestProperties.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final property = controller.latestProperties[index];
                  return PropertyCard(property: property);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
