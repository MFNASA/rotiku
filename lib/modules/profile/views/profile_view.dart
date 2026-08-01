import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';
import 'edit_profile_view.dart';
import '../../order/views/order_history_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi controller langsung di View agar aman dari error "Controller Not Found"
    final ProfileController profileController = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5), // Soft Pink Background
      appBar: AppBar(
        title: const Text(
          "Profil Saya 🎀",
          style: TextStyle(
            color: Color(0xff831843),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Header Avatar & Nama (Klik foto / nama buat edit)
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => EditProfileView());
                    },
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xffF472B6).withOpacity(0.2),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: const CircleAvatar(
                            radius: 48,
                            backgroundColor: Color(0xffFCE7F3),
                            child: Icon(
                              Icons.person_rounded,
                              size: 56,
                              color: Color(0xffEC4899),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xffFB7185),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Nama Reaktif
                  Obx(() => Text(
                        profileController.name.value,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff831843),
                        ),
                      )),
                  const SizedBox(height: 4),

                  // Email Reaktif
                  Obx(() => Text(
                        profileController.email.value,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xffDB2777),
                          fontWeight: FontWeight.w500,
                        ),
                      )),
                  const SizedBox(height: 2),

                  // No Telepon Reaktif (Tambahan baru)
                  Obx(() => Text(
                        profileController.phone.value,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xffEC4899),
                          fontWeight: FontWeight.w400,
                        ),
                      )),
                  const SizedBox(height: 14),

                  // Tombol Edit Profil
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xffEC4899),
                      side: const BorderSide(color: Color(0xffF472B6), width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      backgroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.edit_rounded, size: 14),
                    label: const Text(
                      "Edit Profil",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => EditProfileView());
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Card Menu Opsi
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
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
                children: [
                  // Menu Riwayat Pesanan
                  ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xffFCE7F3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.history_rounded,
                        color: Color(0xffEC4899),
                        size: 20,
                      ),
                    ),
                    title: const Text(
                      "Riwayat Pesanan",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xff831843),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: Color(0xffF472B6),
                    ),
                    onTap: () {
                      Get.to(() => OrderHistoryView());
                    },
                  ),
                  const Divider(
                    color: Color(0xffFFF0F5),
                    thickness: 1.5,
                    height: 1,
                  ),

                  // Menu Alamat Pengiriman
                  Obx(() => ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 4),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xffFCE7F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.location_on_rounded,
                            color: Color(0xffEC4899),
                            size: 20,
                          ),
                        ),
                        title: Text(
                          "Alamat (${profileController.labelAlamat.value})",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xff831843),
                          ),
                        ),
                        subtitle: Text(
                          profileController.detailAlamat.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xffDB2777),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: Color(0xffF472B6),
                        ),
                        onTap: () {
                          Get.to(() => EditAddressView());
                        },
                      )),
                  const Divider(
                    color: Color(0xffFFF0F5),
                    thickness: 1.5,
                    height: 1,
                  ),

                  ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xffFCE7F3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.security_rounded,
                        color: Color(0xffEC4899),
                        size: 20,
                      ),
                    ),
                    title: const Text(
                      "Keamanan & Kata Sandi",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xff831843),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: Color(0xffF472B6),
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tombol Logout
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFFE4E6),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                icon: const Icon(
                  Icons.logout_rounded,
                  color: Color(0xffE11D48),
                  size: 20,
                ),
                label: const Text(
                  "Keluar Akun",
                  style: TextStyle(
                    color: Color(0xffE11D48),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                onPressed: () {
                  Get.offAllNamed('/login');
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}