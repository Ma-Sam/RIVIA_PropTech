import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/controller/register_controller.dart';
import 'package:real_estate_app/view/component/custom_Input_field.dart';

class RegisterPage extends StatelessWidget {
  final RegisterController controller = Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الخلفية
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/login.png"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.6),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          Center(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 45),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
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
                    // عنوان رئيسي
                    Text(
                      "انشاء الحساب",
                      style: GoogleFonts.cairo(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 25),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomInputField(
                          label: "اسم المستخدم",
                          hint: "ادخل اسم المستخدم",
                          icon: Icons.person,
                        ),
                        SizedBox(height: 16),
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
                        SizedBox(height: 16),

                        Obx(
                          () => CustomInputField(
                            label: "تأكيد كلمة المرور",
                            hint: "تأكيد كلمة المرور",
                            icon: Icons.lock,
                            obscureText:
                                controller.isConfirmPasswordHidden.value,
                            onToggleVisibility:
                                controller.toggleConfirmPassword,
                            showVisibilityToggle: true,
                          ),
                        ),
                        SizedBox(height: 24),
                        Center(
                          child: ElevatedButton(
                            onPressed: () {
                              controller.register(
                                "user",
                                "test@mail.com",
                                "123456",
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                4,
                                109,
                                196,
                              ),
                              minimumSize: Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "إنشاء حساب",
                              style: GoogleFonts.cairo(color: Colors.white),
                            ),
                          ),
                        ),

                        // زر تسجيل الدخول
                        Center(
                          child: TextButton(
                            onPressed: () {
                              Get.toNamed("/login");
                            },
                            child: Text(
                              "لديك حساب بالفعل؟ تسجيل الدخول",
                              style: GoogleFonts.cairo(color: Colors.black),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
