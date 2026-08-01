import 'package:get/get.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;

  // Total Item di Keranjang
  int get totalItem => cartItems.fold(0, (sum, item) => sum + (item['qty'] as int? ?? 1));

  // Menghitung Subtotal Harga (Parses angka dari "Rp 12.000")
  int get totalHarga {
    int total = 0;
    for (var item in cartItems) {
      String priceString = item['price'].toString().replaceAll(RegExp(r'[^0-9]'), '');
      int price = int.tryParse(priceString) ?? 0;
      int qty = item['qty'] as int? ?? 1;
      total += price * qty;
    }
    return total;
  }

  void addToCart(Map<String, dynamic> product) {
    int index = cartItems.indexWhere((element) => element['name'] == product['name']);
    if (index != -1) {
      cartItems[index]['qty'] = (cartItems[index]['qty'] ?? 1) + 1;
      cartItems.refresh();
    } else {
      var newItem = Map<String, dynamic>.from(product);
      newItem['qty'] = 1;
      cartItems.add(newItem);
    }
  }

  void increaseQty(int index) {
    cartItems[index]['qty'] = (cartItems[index]['qty'] ?? 1) + 1;
    cartItems.refresh();
  }

  void decreaseQty(int index) {
    if ((cartItems[index]['qty'] ?? 1) > 1) {
      cartItems[index]['qty'] = (cartItems[index]['qty'] ?? 1) - 1;
      cartItems.refresh();
    } else {
      cartItems.removeAt(index);
    }
  }

  // Bersihkan Keranjang setelah Checkout
  void clearCart() {
    cartItems.clear();
  }
}