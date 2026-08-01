import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../cart/controllers/cart_controller.dart';

class DetailView extends StatelessWidget {
  DetailView({super.key});

  // Ambil instance CartController yang sudah di-put sebelumnya
  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    // Menangkap data argument produk yang dikirim dari CategoryView
    final Map<String, dynamic> product = Get.arguments ?? {
      "name": "Roti Favorit",
      "price": "0",
      "image_url": "",
    };

    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5), // Soft Pink Background
      appBar: AppBar(
        title: Text(
          product["name"].toString(),
          style: const TextStyle(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Container Gambar Produk dari URL (Menyesuaikan dengan CategoryView)
            Container(
              width: double.infinity,
              height: 260,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffF472B6).withOpacity(0.12),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  product["image_url"] ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(
                      Icons.bakery_dining_rounded,
                      size: 100,
                      color: Color(0xffEC4899),
                    ),
                  ),
                ),
              ),
            ),

            // Section Info Produk
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product["name"].toString(),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff831843),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Rp ${product["price"]}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffEC4899),
                          ),
                        ),
                      ],
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(
                        color: Color(0xffFFF0F5),
                        thickness: 1.5,
                      ),
                    ),

                    const Text(
                      "Deskripsi Produk ✨",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff831843),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product["description"] ?? "Roti lezat dan gurih buatan Rotiku. Dibuat dari bahan-bahan berkualitas tinggi dan disajikan fresh setiap hari khusus untuk kamu 💕",
                      style: TextStyle(
                        fontSize: 13,
                        color: const Color(0xff831843).withOpacity(0.7),
                        height: 1.6,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Bar Tombol Tambah Ke Keranjang
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffF472B6).withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SizedBox(
          height: 54,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xffF472B6), Color(0xffFB7185)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffF472B6).withOpacity(0.35),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white),
              label: const Text(
                "MASUKKAN KE KERANJANG ✨",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.8,
                ),
              ),
              onPressed: () {
                // Masukkan produk ke Cart via CartController
                cartController.addToCart(product);

                Get.snackbar(
                  "Berhasil ✨",
                  "${product["name"]} berhasil ditambahkan!",
                  snackPosition: SnackPosition.BOTTOM,
                  duration: const Duration(seconds: 2),
                  backgroundColor: const Color(0xff831843),
                  colorText: Colors.white,
                  margin: const EdgeInsets.all(16),
                  borderRadius: 16,
                  icon: const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xffF472B6),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}