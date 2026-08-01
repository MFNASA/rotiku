import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CategoryController extends GetxController {
  var productList = <Map<String, dynamic>>[].obs;
  var isLoading = true.obs;
  var selectedCategory = 'Semua'.obs;

  // List kategori tiruan untuk filter frontend
  final List<String> categories = ['Semua', 'Roti Manis', 'Roti Bakar', 'Pastry'];

  // Ganti dengan URL Ngrok aktif kamu
  final String baseUrl = 'https://deluge-delirium-raft.ngrok-free.dev';

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse('$baseUrl/api/products'));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        productList.value = data.map((item) => {
          'id': item['id'],
          'name': item['name'],
          'price': item['price'],
          'image_url': item['image_url'],
          // Karena backend belum ada kategori, kita tentukan kategori dummy berdasarkan nama
          'category': _assignDummyCategory(item['name'])
        }).toList();
      }
    } catch (e) {
      print("Error fetch products: $e");
    } finally {
      isLoading(false);
    }
  }

  String _assignDummyCategory(String name) {
    String lower = name.toLowerCase();
    if (lower.contains('cheese') || lower.contains('choco')) return 'Roti Manis';
    if (lower.contains('bakar')) return 'Roti Bakar';
    return 'Pastry';
  }

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory.value == 'Semua') {
      return productList;
    }
    return productList.where((p) => p['category'] == selectedCategory.value).toList();
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
  }
}