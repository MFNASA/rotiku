import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AdminController extends GetxController {
  final nameController = TextEditingController();
  final priceController = TextEditingController();

  var isLoading = false.obs;

  // Sesuaikan IP sesuai konfigurasi backend kamu
  static const String baseUrl = "http://192.168.1.3:5000/api";

  Future<void> addProduct() async {
    String name = nameController.text.trim();
    String priceText = priceController.text.trim();

    if (name.isEmpty || priceText.isEmpty) {
      Get.snackbar(
        "Peringatan",
        "Nama dan Harga roti tidak boleh kosong!",
        backgroundColor: Colors.amber,
        colorText: Colors.black,
      );
      return;
    }

    int? price = int.tryParse(priceText);
    if (price == null) {
      Get.snackbar(
        "Peringatan",
        "Harga harus berupa angka valid!",
        backgroundColor: Colors.amber,
        colorText: Colors.black,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/products'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "price": price,
        }),
      );

      isLoading.value = false;

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          "Berhasil",
          "Produk roti berhasil ditambahkan!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Reset Form
        nameController.clear();
        priceController.clear();
      } else {
        Get.snackbar(
          "Gagal",
          "Terjadi kesalahan saat menambah produk.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Tidak dapat terhubung ke server!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    priceController.dispose();
    super.onClose();
  }
}