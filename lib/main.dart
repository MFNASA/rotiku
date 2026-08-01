import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import alur halaman kamu
import 'modules/login/views/login_view.dart';
import 'modules/navigation/views/navigation_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Rotiku',
      debugShowCheckedModeBanner: false,
      
      // Set alur awal aplikasi ke LoginView
      initialRoute: '/login', 
      
      // Daftar Route / Halaman Aplikasi
      getPages: [
        GetPage(
          name: '/login',
          page: () => const LoginView(), // Ganti sesuai nama class LoginView kamu
        ),
        GetPage(
          name: '/main',
          page: () => const NavigationView(), // Halaman utama setelah login berhasil
        ),
      ],
    );
  }
}