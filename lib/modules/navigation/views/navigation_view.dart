import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/navigation_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../home/views/home_view.dart';
import '../../category/views/category_view.dart'; // Import view kategori yang baru dibuat
import '../../cart/views/cart_view.dart';
import '../../profile/views/profile_view.dart';

class NavigationView extends StatelessWidget {
  const NavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navController = Get.put(NavigationController());
    final CartController cartController = Get.put(CartController());

    // Daftar halaman diubah menjadi 4 menu
    final List<Widget> pages = [
      const HomeView(),
      const CategoryView(), // Menu Kategori baru
      CartView(),
      ProfileView(),
    ];

    return Scaffold(
      body: Obx(() => pages[navController.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: (index) => navController.changeIndex(index),
          type: BottomNavigationBarType.fixed, // Wajib fixed kalau menu lebih dari 3
          selectedItemColor: Colors.pink,
          unselectedItemColor: Colors.grey,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.category), // Icon untuk kategori
              label: 'Kategori',
            ),
            BottomNavigationBarItem(
              icon: Badge(
                label: Text('${cartController.totalItem}'),
                isLabelVisible: cartController.totalItem > 0,
                child: const Icon(Icons.shopping_cart),
              ),
              label: 'Cart',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}