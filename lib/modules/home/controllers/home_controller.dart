import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomeController extends GetxController {
  var allProducts = <Map<String, dynamic>>[].obs;
  var displayedProducts = <Map<String, dynamic>>[].obs;
  var isLoading = true.obs;

  // Domain Ngrok publik yang sedang aktif
  final String productApiUrl = 'https://deluge-delirium-raft.ngrok-free.dev/api/products';

  @override
  void onInit() {
    super.onInit();
    fetchProducts(); // Dipanggil otomatis saat halaman Home dibuka
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);

      final response = await http.get(Uri.parse(productApiUrl));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        List<Map<String, dynamic>> loadedProducts = 
            List<Map<String, dynamic>>.from(data);

        allProducts.assignAll(loadedProducts);
        displayedProducts.assignAll(loadedProducts);
      } else {
        print("Gagal mengambil data produk: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading(false);
    }
  }

  void filterProducts(String query) {
    if (query.trim().isEmpty) {
      displayedProducts.assignAll(allProducts);
    } else {
      displayedProducts.assignAll(
        allProducts.where((p) =>
            p['name'].toString().toLowerCase().contains(query.toLowerCase())),
      );
    }
  }

  // --- TAMBAHAN FITUR FAVORIT & REVIEW ---

  // 1. Fungsi Toggle Favorit (Otomatis naik ke urutan teratas)
  void toggleFavorite(Map<String, dynamic> item) {
    item['isFavorite'] = !(item['isFavorite'] ?? false);
    
    // Urutkan ulang: produk yang berstatus favorit ditaruh di posisi paling atas
    displayedProducts.sort((a, b) {
      bool favA = a['isFavorite'] ?? false;
      bool favB = b['isFavorite'] ?? false;
      if (favA && !favB) return -1;
      if (!favA && favB) return 1;
      return 0;
    });
    
    displayedProducts.refresh();
  }

  // 2. Fungsi Kirim Ulasan / Rating Produk
  void submitReview(Map<String, dynamic> item, double rating, String reviewText) {
    item['rating'] = rating;
    item['lastReview'] = reviewText;
    
    // Perbarui state tampilan
    displayedProducts.refresh();
  }
}