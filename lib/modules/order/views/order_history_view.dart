import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/order_controller.dart';

class OrderHistoryView extends StatelessWidget {
  OrderHistoryView({super.key});

  // Diubah menggunakan Get.put() agar controller otomatis dibuat/diinisialisasi
  final OrderController orderController = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5), // Soft Pink Background
      appBar: AppBar(
        title: const Text(
          "Riwayat Pesanan 📑",
          style: TextStyle(
            color: Color(0xff831843),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xff831843),
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (orderController.orderHistory.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xffF472B6).withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Text(
                    "📜",
                    style: TextStyle(fontSize: 54),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  "Belum Ada Transaksi",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff831843),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Yuk pesan roti favoritmu sekarang! ✨",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xffDB2777),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          itemCount: orderController.orderHistory.length,
          itemBuilder: (context, index) {
            final order = orderController.orderHistory[index];
            final List items = order["items"] ?? [];

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffF472B6).withOpacity(0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ID Pesanan & Tanggal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${order["id"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xff831843),
                        ),
                      ),
                      Text(
                        "${order["date"]}",
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xff9CA3AF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Badge Status Pesanan
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xffFCE7F3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${order["status"]}",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffEC4899),
                      ),
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(
                      color: Color(0xffFFF0F5),
                      thickness: 1.5,
                    ),
                  ),

                  // List Singkat Barang yang Dibeli
                  Column(
                    children: items.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${item['name']} (x${item['qty'] ?? 1})",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xff831843),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "${item['price']}",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xffDB2777),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 12),

                  // Metode Pembayaran & Total Bayar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Metode: ${order["paymentMethod"]}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xff9CA3AF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Rp ${order["totalPrice"]}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffEC4899),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}