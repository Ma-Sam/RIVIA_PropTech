import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: Get.width * 0.7,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 15),
            Image.asset("assets/images/logo.png", height: 50),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.home, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.toNamed("/");
                  },
                  child: Text(
                    "الرئيسية",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.hotel, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "قريباً ✨",
                      titleStyle: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.blue,
                      ),
                      middleText: "سيتم توفير هذا الخيار قريباً",
                      middleTextStyle: GoogleFonts.cairo(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      radius: 20,
                      confirm: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.back();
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
                    "فنادق",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.sell, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "قريباً ✨",
                      titleStyle: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.blue,
                      ),
                      middleText: "سيتم توفير هذا الخيار قريباً",
                      middleTextStyle: GoogleFonts.cairo(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      radius: 20,
                      confirm: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.back();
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
                    "بيع",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.key, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "قريباً ✨",
                      titleStyle: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.blue,
                      ),
                      middleText: "سيتم توفير هذا الخيار قريباً",
                      middleTextStyle: GoogleFonts.cairo(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      radius: 20,
                      confirm: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.back();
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
                    "إيجار",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.maps_home_work_rounded, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.toNamed("/editeproperty");
                  },
                  child: Text(
                    "عقاراتي",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.shopping_bag_rounded, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.toNamed("/pyament");
                  },
                  child: Text(
                    "حجوزاتي",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.person, color: Colors.grey),
                TextButton(
                  onPressed: () {
                    Get.toNamed("/dashboard");
                  },
                  child: Text(
                    "الملف الشخصي",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.settings, color: Colors.grey),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "الاعدادات",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.verified_user, color: Colors.grey),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "التحقق من هوية المستخدم",
                    style: GoogleFonts.cairo(color: Colors.black),
                  ),
                ),
              ],
            ),

            SizedBox(height: 25),
            ListTile(
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed("/login");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 5,
                  ),
                  child: Text("تسجيل الدخول", style: GoogleFonts.cairo()),
                ),
              ),
            ),

            Divider(),
            ListTile(
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed("/register");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 5,
                  ),
                  child: Text("أنشاء الحساب", style: GoogleFonts.cairo()),
                ),
              ),
            ),
              SizedBox(height:5),
            Text("النسخة التجريبية",style: GoogleFonts.cairo(),)
          ],
        ),
      ),
    );
  }
}
