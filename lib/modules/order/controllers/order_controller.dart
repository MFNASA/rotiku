import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class OrderController extends GetxController {
  var orderHistory = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  // Domain Ngrok publik kamu yang sedang aktif
  final String baseUrl = 'https://deluge-delirium-raft.ngrok-free.dev/api';

  @override
  void onInit() {
    super.onInit();
    fetchOrders(); // Otomatis ambil riwayat pesanan saat controller pertama kali dimuat
  }

  // Fungsi untuk mengambil daftar riwayat pesanan dari Flask backend
  Future<void> fetchOrders() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse('$baseUrl/orders'));

      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        orderHistory.value = data.map((order) {
          // Parsing item_json kembali menjadi List jika disimpan dalam bentuk string di DB
          List parsedItems = [];
          try {
            if (order['items_json'] != null) {
              parsedItems = json.decode(order['items_json']);
            }
          } catch (_) {
            parsedItems = [];
          }

          return {
            "id": order['id'],
            "date": order['date'],
            "items": parsedItems,
            "totalPrice": order['total_price'],
            "address": order['address'],
            "paymentMethod": order['payment_method'],
            "status": order['status'],
          };
        }).toList();
      }
    } catch (e) {
      print("Error fetching orders: $e");
    } finally {
      isLoading(false);
    }
  }

  // Fungsi Checkout & Kirim Data ke Backend Flask
  Future<void> addOrder({
    required List<dynamic> items,
    required int totalPrice,
    required String address,
    required String paymentMethod,
  }) async {
    try {
      isLoading(true);

      final response = await http.post(
        Uri.parse('$baseUrl/checkout'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "items": items,
          "total_price": totalPrice,
          "address": address,
          "payment_method": paymentMethod,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        final String officialOrderId = responseData['order_id'];
        final String? redirectUrl = responseData['redirect_url'];

        // Refresh ulang data riwayat pesanan dari server agar langsung tampil
        await fetchOrders();

        // JIKA MEMILIH MIDTRANS & ADA REDIRECT URL
        if (paymentMethod.contains("Midtrans") &&
            redirectUrl != null &&
            redirectUrl.isNotEmpty) {
          final Uri url = Uri.parse(redirectUrl);

          try {
            bool launched = await launchUrl(
              url,
              mode: LaunchMode.externalApplication,
            );
            if (!launched) {
              Get.snackbar(
                "Info Pembayaran",
                "Silakan buka tautan Midtrans berikut jika browser tidak terbuka otomatis.",
                backgroundColor: Colors.amber,
                colorText: Colors.black,
              );
            }
          } catch (e) {
            Get.snackbar(
              "Error Launch",
              "Gagal membuka browser Midtrans: $e",
              backgroundColor: Colors.redAccent,
              colorText: Colors.white,
            );
          }
        } else {
          Get.snackbar(
            "Pesanan Berhasil! 🌸",
            "Tunjukkan Kode $officialOrderId ke kasir ya!",
            snackPosition: SnackPosition.TOP,
            backgroundColor: const Color(0xff831843),
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          "Gagal",
          responseData['message'] ?? "Gagal memproses orderan",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Error order: $e");
      Get.snackbar(
        "Koneksi Gagal",
        "Gagal terhubung ke server. Pastikan Ngrok & Flask aktif!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}