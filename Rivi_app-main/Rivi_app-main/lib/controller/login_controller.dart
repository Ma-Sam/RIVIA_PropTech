import 'package:get/get.dart';

class LoginController extends GetxController {
  var isPasswordHidden = true.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login(String email, String password) {
    // هنا منطق تسجيل الدخول
    print("Login with $email, $password");
    Get.to("/");
  }
}
