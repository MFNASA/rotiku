import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../navigation/views/navigation_view.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordHidden = true.obs;
  var isLoading = false.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // 1. Validasi Input Kosong
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Perhatian",
        "Email dan password wajib diisi!",
        backgroundColor: Colors.amber,
        colorText: Colors.black,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    // 2. Validasi Format Email Sederhana
    if (!GetUtils.isEmail(email)) {
      Get.snackbar(
        "Format Salah",
        "Masukkan alamat email yang valid!",
        backgroundColor: Colors.amber,
        colorText: Colors.black,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    try {
      isLoading.value = true;

      // Request ke ApiService (yang nembak Ngrok)
      var res = await ApiService.login(email, password);

      if (res != null && res['success'] == true) {
        Get.snackbar(
          "Berhasil 🌸",
          res['message'] ?? "Login berhasil!",
          backgroundColor: const Color(0xff831843),
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );

        // Pindah ke Halaman Utama & Hapus tumpukan Navigasi Login
        Get.offAll(() => const NavigationView());
      } else {
        Get.snackbar(
          "Gagal Login",
          res?['message'] ?? "Email atau password salah!",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      // 3. Handling jika Ngrok / Server Flask Bermasalah
      Get.snackbar(
        "Koneksi Gagal",
        "Tidak dapat terhubung ke server. Pastikan Ngrok & Flask running!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      print("Login Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}