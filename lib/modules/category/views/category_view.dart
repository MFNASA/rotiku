import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/category_controller.dart';
import '../../detail/views/detail_view.dart'; // Import halaman detail produk

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryController controller = Get.put(CategoryController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Produk 🥐', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Filter Chips Kategori
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                String cat = controller.categories[index];
                
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Obx(() {
                    bool isSelected = controller.selectedCategory.value == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: Colors.pink.shade200,
                      backgroundColor: Colors.pink.shade50,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.pink.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) => controller.changeCategory(cat),
                    );
                  }),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          // 2. List Produk Berdasarkan Kategori
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator(color: Colors.pink));
              }

              var listProduk = controller.filteredProducts;

              if (listProduk.isEmpty) {
                return const Center(
                  child: Text(
                    'Tidak ada produk di kategori ini.',
                    style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: listProduk.length,
                itemBuilder: (context, index) {
                  var product = listProduk[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        // Navigasi langsung ke DetailView dengan membawa data produk via arguments
                        Get.to(() => DetailView(), arguments: product);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                product['image_url'] ?? '',
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image, size: 60, color: Colors.grey),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product['name'] ?? '',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Rp ${product['price']}',
                                    style: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.pink.shade50,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      product['category'] ?? '',
                                      style: TextStyle(fontSize: 10, color: Colors.pink.shade700, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}