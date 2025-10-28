import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/view/screens/dashbord_screen.dart';
import 'package:real_estate_app/view/screens/edite_property_screen.dart';
import 'package:real_estate_app/view/screens/login_screen.dart';
import 'package:real_estate_app/view/screens/home_screen.dart';
import 'package:real_estate_app/view/screens/property_details_screen.dart';
import 'package:real_estate_app/view/screens/pyament_screen.dart';
import 'package:real_estate_app/view/screens/register_screen.dart';
import 'package:real_estate_app/view/screens/virtual_tour_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: "/", page: () => HomePage()),
        GetPage(name: "/login", page: () => LoginPage()),
        GetPage(name: "/register", page: () => RegisterPage()),
        GetPage(name: "/property-details", page: () => PropertyDetailsPage(property:Get.arguments)),
        GetPage(name: "/editeproperty", page: ()=> EditPropertyPage()),
        GetPage(name: "/payment", page: ()=>  PaymentPage()),
        GetPage(name: "/dashboard", page: ()=>  UserDashboardPage()),
        GetPage(name: "/uploadpage", page: () => UploadPage())
      ],
      
    );
  }
}
