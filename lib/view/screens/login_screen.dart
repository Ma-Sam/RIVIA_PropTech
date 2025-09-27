import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/controller/login_controller.dart';
import 'package:real_estate_app/view/component/custom_Input_field.dart';

class LoginPage extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    "assets/images/login.png",
                  ), // غير المسار حسب الصورة عندك
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.6), // شفافية
                    BlendMode.darken,
                  ),
                ),
              ),
            ),

            Center(
              child: Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 250),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(
                    0.9,
                  ), // صندوق أبيض شفاف قليلاً
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  
                  children: [
                     Text(
                      "تسجيل الدخول ",
                      style: GoogleFonts.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 25),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomInputField(
                          label: "البريد الالكتروني",
                          hint: "ادخل بريد الكتروني",
                          icon: Icons.email,
                        ),
                        SizedBox(height: 16),
                        Obx(
                          () => CustomInputField(
                            label: "كلمة المرور",
                            hint: "كلمة المرور",
                            icon: Icons.lock,
                            obscureText: controller.isPasswordHidden.value,
                            onToggleVisibility: controller.togglePassword,
                            showVisibilityToggle: true,
                          ),
                        ),
                       
                      ],
                    ),
                     SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            controller.login("test@mail.com", "123456");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 4, 109, 196),
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "تسجيل الدخول",
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.toNamed("/register");
                          },
                          child: Text(
                            "إنشاء حساب جديد",
                            style: GoogleFonts.cairo(color: Colors.black),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
