import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  // Domain Ngrok publik yang sedang aktif
  static const String baseUrl = "https://deluge-delirium-raft.ngrok-free.dev/api";

  // Header standar untuk mengabaikan halaman peringatan Ngrok & set JSON
  static const Map<String, String> headers = {
    "Content-Type": "application/json",
    "ngrok-skip-browser-warning": "true",
  };

  // 1. Get Products
  static Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> body = json.decode(response.body);
        return body
            .map((dynamic item) => Product.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        print('Server Error: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Connection Error: $e');
      return [];
    }
  }

  // 2. Login
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: headers,
        body: json.encode({"email": email, "password": password}),
      );
      return json.decode(response.body);
    } catch (e) {
      return {"success": false, "message": "Gagal terhubung ke server!"};
    }
  }

  // 3. Register
  static Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: headers,
        body: json.encode({"name": name, "email": email, "password": password}),
      );
      return json.decode(response.body);
    } catch (e) {
      return {"success": false, "message": "Gagal terhubung ke server!"};
    }
  }

  // 4. Checkout
  static Future<Map<String, dynamic>> checkout({
    required List<dynamic> items,
    required int totalPrice,
    required String address,
    required String paymentMethod,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/checkout'),
        headers: headers,
        body: json.encode({
          "items": items,
          "total_price": totalPrice,
          "address": address,
          "payment_method": paymentMethod,
        }),
      );
      return json.decode(response.body);
    } catch (e) {
      return {"status": "error", "message": "Gagal terhubung ke server!"};
    }
  }
}