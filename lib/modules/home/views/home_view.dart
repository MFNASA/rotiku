import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../cart/controllers/cart_controller.dart';
import '../../detail/views/detail_view.dart';
import '../controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.put(HomeController());
    final CartController cartController = Get.put(CartController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffFFF0F5), Color(0xffFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            color: const Color(0xffFF69B4),
            backgroundColor: Colors.white,
            onRefresh: () async {
              await homeController.fetchProducts();
            },
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Bar
                  _buildAppBar(),

                  const SizedBox(height: 20),

                  // Greeting Section
                  _buildGreeting(),

                  const SizedBox(height: 20),

                  // Search Bar
                  _buildSearchBar(homeController),

                  const SizedBox(height: 24),

                  // Banner Promo
                  _buildBannerPromo(),

                  const SizedBox(height: 28),

                  // Header Menu Section
                  _buildMenuHeader(),

                  const SizedBox(height: 16),

                  // GridView Produk (Reactive dengan Obx)
                  Obx(() {
                    if (homeController.isLoading.value) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: CircularProgressIndicator(color: Color(0xffF472B6)),
                        ),
                      );
                    }

                    if (homeController.displayedProducts.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Text("🧁", style: TextStyle(fontSize: 40)),
                              SizedBox(height: 10),
                              Text(
                                "Belum ada roti tersedia nih...",
                                style: TextStyle(fontSize: 14, color: Color(0xffDB2777)),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: homeController.displayedProducts.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.62,
                      ),
                      itemBuilder: (context, index) {
                        final Map<String, dynamic> item = homeController.displayedProducts[index];
                        return _buildProductCard(context, item, cartController, homeController);
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGET EXTRACTED FOR CLEAN CODE ---

  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xffFFB6C1).withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: const Text("🍞", style: TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 10),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffDB2777),
                ),
                children: [
                  TextSpan(text: "Rotiku"),
                  TextSpan(text: " 💕", style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xffFCE7F3),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.favorite_rounded,
            color: Color(0xffEC4899),
            size: 22,
          ),
        ),
      ],
    );
  }

  Widget _buildGreeting() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Freshly Baked Daily! ✨",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xffEC4899),
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 4),
        Text(
          "Mau Roti Manis\nApa Hari Ini? 🌸",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Color(0xff831843),
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(HomeController homeController) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffF472B6).withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        style: const TextStyle(color: Color(0xff831843), fontSize: 14),
        onChanged: (value) => homeController.filterProducts(value),
        decoration: InputDecoration(
          hintText: "Cari roti favorit kamu... 🥐",
          hintStyle: TextStyle(
            color: const Color(0xffDB2777).withOpacity(0.4),
            fontSize: 13,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xffF472B6),
            size: 22,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildBannerPromo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xffF472B6), Color(0xffFB7185)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffF472B6).withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "💖 Promo Spesial Hari Ini",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Diskon 30%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Nikmati kelezatan roti lembut fresh dari oven!",
                  style: TextStyle(
                    color: Color(0xffFFF1F2),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text("🍰", style: TextStyle(fontSize: 24)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Pilihan Menu 🧁",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xff831843),
          ),
        ),
        Text(
          "Fresh & Yummy",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xffDB2777),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    Map<String, dynamic> item,
    CartController cartController,
    HomeController homeController,
  ) {
    bool isFav = item['isFavorite'] == true;
    double rating = (item['rating'] ?? 5.0).toDouble();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xffFCE7F3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffF472B6).withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () {
          Get.to(() => DetailView(), arguments: item);
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF1F2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          item['image_url'] ?? '',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Text("🥐", style: TextStyle(fontSize: 36)),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: () {
                              homeController.toggleFavorite(item);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                size: 16,
                                color: isFav ? Colors.redAccent : const Color(0xffFB7185),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "${item["name"] ?? "-"}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xff831843),
                ),
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rp ${item["price"] ?? "0"}",
                    style: const TextStyle(
                      color: Color(0xffEC4899),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  SizedBox(
                    height: 32,
                    width: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        _showReviewDialog(context, item, homeController);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        side: const BorderSide(color: Color(0xffF472B6)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Icon(Icons.rate_review_rounded, size: 14, color: Color(0xffDB2777)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.to(() => DetailView(), arguments: item);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          side: const BorderSide(color: Color(0xffF472B6)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Detail",
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xffDB2777),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  SizedBox(
                    height: 32,
                    width: 32,
                    child: ElevatedButton(
                      onPressed: () {
                        cartController.addToCart(item);
                        Get.snackbar(
                          "Yey! 🛒",
                          "${item["name"]} masuk keranjang~",
                          snackPosition: SnackPosition.BOTTOM,
                          duration: const Duration(seconds: 1),
                          backgroundColor: const Color(0xffF472B6),
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(16),
                          borderRadius: 14,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffF472B6),
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReviewDialog(BuildContext context, Map<String, dynamic> item, HomeController homeController) {
    double tempRating = 5.0;
    final TextEditingController reviewController = TextEditingController();

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          "Ulas ${item['name'] ?? 'Produk'} 🧁",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff831843)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Beri Rating Bintang:", style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 6),
            StatefulBuilder(
              builder: (context, setStateModal) {
                return Row(
                  children: List.generate(5, (index) {
                    return IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Icon(
                        index < tempRating ? Icons.star_rounded : Icons.star_border_rounded,
                        color: Colors.amber,
                        size: 28,
                      ),
                      onPressed: () {
                        setStateModal(() {
                          tempRating = (index + 1).toDouble();
                        });
                      },
                    );
                  }),
                );
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: reviewController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Tulis ulasan jujur kamu di sini...",
                hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.all(10),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Batal", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffF472B6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              homeController.submitReview(item, tempRating, reviewController.text);
              Get.back();
              Get.snackbar(
                "Terima Kasih! ✨",
                "Ulasan kamu berhasil dikirim.",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: const Color(0xffF472B6),
                colorText: Colors.white,
              );
            },
            child: const Text("Kirim", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}