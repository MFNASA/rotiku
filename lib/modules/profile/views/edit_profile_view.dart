import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class EditProfileView extends StatelessWidget {
  EditProfileView({super.key});

  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final nameController =
        TextEditingController(text: profileController.name.value);
    final emailController =
        TextEditingController(text: profileController.email.value);
    final phoneController =
        TextEditingController(text: profileController.phone.value);

    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5), // Soft Pink Background
      appBar: AppBar(
        title: const Text(
          "Edit Profil ✏️",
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
        padding: const EdgeInsets.all(20.0),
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
              _buildCustomTextField(
                controller: nameController,
                label: "Nama Lengkap",
                icon: Icons.person_rounded,
              ),
              const SizedBox(height: 16),
              _buildCustomTextField(
                controller: emailController,
                label: "Email",
                icon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              _buildCustomTextField(
                controller: phoneController,
                label: "Nomor Telepon",
                icon: Icons.phone_rounded,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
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
                        blurRadius: 12,
                        offset: const Offset(0, 5),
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
                    onPressed: () {
                      profileController.updateProfile(
                        nameController.text,
                        emailController.text,
                        phoneController.text,
                      );
                      Get.back();
                      Get.snackbar(
                        "Berhasil ✨",
                        "Profil kamu berhasil diperbarui!",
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
                    child: const Text(
                      "SIMPAN PERUBAHAN ✨",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EditAddressView extends StatelessWidget {
  EditAddressView({super.key});

  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final labelController =
        TextEditingController(text: profileController.labelAlamat.value);
    final detailController =
        TextEditingController(text: profileController.detailAlamat.value);

    return Scaffold(
      backgroundColor: const Color(0xffFFF0F5), // Soft Pink Background
      appBar: AppBar(
        title: const Text(
          "Edit Alamat 🏠",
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
        padding: const EdgeInsets.all(20.0),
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
              _buildCustomTextField(
                controller: labelController,
                label: "Label Alamat (ex: Rumah, Toko)",
                icon: Icons.label_rounded,
              ),
              const SizedBox(height: 16),
              _buildCustomTextField(
                controller: detailController,
                label: "Alamat Lengkap",
                icon: Icons.location_on_rounded,
                maxLines: 3,
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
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
                        blurRadius: 12,
                        offset: const Offset(0, 5),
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
                    onPressed: () {
                      profileController.updateAddress(
                        labelController.text,
                        detailController.text,
                      );
                      Get.back();
                      Get.snackbar(
                        "Berhasil ✨",
                        "Alamat pengiriman berhasil diperbarui!",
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
                    child: const Text(
                      "SIMPAN ALAMAT ✨",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Helper Widget untuk TextField bergaya Soft Cute Pastel
Widget _buildCustomTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  int maxLines = 1,
  TextInputType keyboardType = TextInputType.text,
}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,
    keyboardType: keyboardType,
    style: const TextStyle(
      color: Color(0xff831843),
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: Color(0xffDB2777),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: Icon(icon, color: const Color(0xffEC4899), size: 20),
      filled: true,
      fillColor: const Color(0xffFFF0F5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xffFCE7F3), width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xffF472B6), width: 2),
      ),
    ),
  );
}