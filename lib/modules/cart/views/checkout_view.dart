import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/cart_controller.dart';
import '../../order/controllers/order_controller.dart';
import '../../../data/services/api_service.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final CartController cartController = Get.find<CartController>();
  final OrderController orderController = Get.put(OrderController());

  final addressC = TextEditingController(text: "Jl. Contoh Alamat No. 123");
  
  // Default metode pembayaran & tipe pesanan
  String selectedPayment = "Bayar di Kasir 🏪";
  String orderType = "Take Away 🛍️"; // Pilihan: Take Away atau Dine In
  
  // Biaya admin untuk Take Away (bisa disesuaikan nominalnya)
  final double adminFeeTakeAway = 2000; 

  // Hitung total akhir termasuk biaya admin jika Take Away
  double get finalTotal {
    double baseTotal = double.tryParse(cartController.totalHarga.toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0.0;
    if (orderType == "Take Away 🛍️") {
      return baseTotal + adminFeeTakeAway;
    }
    return baseTotal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5),
      appBar: AppBar(
        title: const Text(
          "Checkout Pesanan 🌸",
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
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Tipe Pesanan (Take Away / Makan di Sini)
            const Text(
              "Pilih Tipe Pesanan 🍽️",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff831843),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildOrderTypeCard(
                    title: "Take Away 🛍️",
                    subtitle: "Ada biaya admin +Rp 2.000",
                    value: "Take Away 🛍️",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOrderTypeCard(
                    title: "Makan di Sini 🥢",
                    subtitle: "Bebas biaya admin",
                    value: "Makan di Sini 🥢",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Section Alamat Pengiriman / Catatan Meja
            Text(
              orderType == "Take Away 🛍️" ? "Alamat Pengiriman / Catatan" : "Nomor Meja / Catatan Tempat",
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff831843),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffF472B6).withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                controller: addressC,
                maxLines: 2,
                style: const TextStyle(color: Color(0xff831843), fontSize: 14),
                decoration: InputDecoration(
                  hintText: orderType == "Take Away 🛍️" ? "Masukkan alamat lengkap..." : "Contoh: Meja No. 05",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Icon(
                      orderType == "Take Away 🛍️" ? Icons.location_on_outlined : Icons.table_restaurant_outlined, 
                      color: const Color(0xffF472B6),
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.transparent,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Section Metode Pembayaran
            const Text(
              "Pilih Metode Pembayaran 💳",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff831843),
              ),
            ),
            const SizedBox(height: 10),

            // Option 1: Bayar di Kasir
            _buildPaymentOption(
              title: "Bayar di Kasir 🏪",
              subtitle: "Tunai / QRIS di kasir outlet",
              value: "Bayar di Kasir 🏪",
              icon: Icons.storefront_rounded,
            ),
            const SizedBox(height: 10),

            // Option 2: Midtrans / Online Payment
            _buildPaymentOption(
              title: "Midtrans (E-Wallet / Bank) 💳",
              subtitle: "GoPay, ShopeePay, Transfer Bank",
              value: "Midtrans 💳",
              icon: Icons.account_balance_wallet_rounded,
            ),

            const SizedBox(height: 24),

            // Ringkasan Item
            const Text(
              "Ringkasan Pesanan 🧁",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff831843),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  ...cartController.cartItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "${item['name']} (x${item['qty'] ?? 1})",
                              style: const TextStyle(
                                color: Color(0xff831843),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            "${item['price']}",
                            style: const TextStyle(
                              color: Color(0xffEC4899),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(height: 24),
                  
                  // Subtotal Produk
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal Produk", style: TextStyle(color: Color(0xff831843))),
                      Text("Rp ${cartController.totalHarga}", style: const TextStyle(color: Color(0xff831843), fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Biaya Admin (Muncul jika Take Away)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        orderType == "Take Away 🛍️" ? "Biaya Admin (Take Away)" : "Biaya Admin (Makan di Sini)",
                        style: const TextStyle(color: Color(0xff831843)),
                      ),
                      Text(
                        orderType == "Take Away 🛍️" ? "Rp ${adminFeeTakeAway.toInt()}" : "Rp 0",
                        style: const TextStyle(color: Color(0xff831843), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  const Divider(height: 24),
                  
                  // Total Pembayaran Akhir
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Pembayaran",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xff831843),
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Rp ${finalTotal.toInt()}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xffEC4899),
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Tombol Buat Pesanan / Konfirmasi
            SizedBox(
              width: double.infinity,
              height: 54,
              child: Obx(
                () => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Color(0xffF472B6), Color(0xffFB7185)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xffF472B6).withOpacity(0.35),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: orderController.isLoading.value
                        ? null
                        : () async {
                            // Gabungkan catatan tipe pesanan ke dalam alamat/keterangan
                            String finalAddressInfo = "[$orderType] ${addressC.text}";

                            // 1. Jika memilih Midtrans 💳
                            if (selectedPayment == "Midtrans 💳") {
                              Get.dialog(
                                const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xffF472B6),
                                  ),
                                ),
                                barrierDismissible: false,
                              );

                              var response = await ApiService.checkout(
                                items: cartController.cartItems,
                                totalPrice: finalTotal.toInt(),
                                address: finalAddressInfo,
                                paymentMethod: selectedPayment,
                              );

                              Get.back(); // Tutup loading dialog

                              if (response['status'] == 'success') {
                                String? redirectUrl = response['redirect_url'];

                                if (redirectUrl != null && redirectUrl.isNotEmpty) {
                                  final Uri url = Uri.parse(redirectUrl);

                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(
                                      url,
                                      mode: LaunchMode.externalApplication,
                                    );
                                    
                                    cartController.cartItems.clear();
                                    Get.back();
                                  } else {
                                    Get.snackbar(
                                      "Error", 
                                      "Gagal membuka halaman pembayaran Midtrans",
                                      backgroundColor: Colors.red[400],
                                      colorText: Colors.white,
                                    );
                                  }
                                } else {
                                  Get.snackbar(
                                    "Error", 
                                    "URL pembayaran tidak ditemukan dari server",
                                    backgroundColor: Colors.red[400],
                                    colorText: Colors.white,
                                  );
                                }
                              } else {
                                Get.snackbar(
                                  "Gagal", 
                                  response['message'] ?? "Terjadi kesalahan server",
                                  backgroundColor: Colors.red[400],
                                  colorText: Colors.white,
                                );
                              }
                            } 
                            
                            // 2. Jika memilih Bayar di Kasir 🏪
                            else {
                              await orderController.addOrder(
                                items: List.from(cartController.cartItems),
                                totalPrice: finalTotal.toInt(),
                                address: finalAddressInfo,
                                paymentMethod: selectedPayment,
                              );

                              cartController.cartItems.clear();
                              Get.back();
                            }
                          },
                    child: orderController.isLoading.value
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(color: Colors.white),
                          )
                        : const Text(
                            "KONFIRMASI PESANAN ✨",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pilihan Tipe Pesanan (Take Away / Makan di Sini)
  Widget _buildOrderTypeCard({
    required String title,
    required String subtitle,
    required String value,
  }) {
    bool isSelected = orderType == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          orderType = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xffF472B6) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffF472B6).withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xff831843),
                    ),
                  ),
                ),
                Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                  color: isSelected ? const Color(0xffF472B6) : Colors.grey.shade400,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? const Color(0xffEC4899) : Colors.grey.shade600,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pembantu pilihan pembayaran
  Widget _buildPaymentOption({
    required String title,
    required String subtitle,
    required String value,
    required IconData icon,
  }) {
    bool isSelected = selectedPayment == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xffF472B6) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffF472B6).withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xffF472B6), size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xff831843),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xffDB2777),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: isSelected ? const Color(0xffF472B6) : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}