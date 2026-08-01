import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProfileController extends GetxController {
  var name = 'Memuat...'.obs;
  var email = 'Memuat...'.obs;
  var phone = ''.obs;

  var labelAlamat = 'Rumah / Toko'.obs;
  var detailAlamat = 'Jl. Dukuhbangsa, Jatinegara, Tegal'.obs;

  // Ganti dengan URL Ngrok aktif kamu saat ini
  final String baseUrl = 'https://deluge-delirium-raft.ngrok-free.dev'; 

  @override
  void onInit() {
    super.onInit();
    // Anggap kita mengambil user dengan ID = 1 (atau sesuaikan ID user yang sedang login)
    fetchUserProfile(1); 
  }

  void fetchUserProfile(int userId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/user/$userId'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final userData = data['user'];
          name.value = userData['name'] ?? 'Tanpa Nama';
          email.value = userData['email'] ?? 'Tanpa Email';
          phone.value = userData['phone'] ?? '081234567890';
        }
      } else {
        Get.snackbar("Error", "Gagal mengambil data profil dari server");
      }
    } catch (e) {
      print("Error koneksi: $e");
    }
  }

  void updateProfile(String newName, String newEmail, String newPhone) {
    name.value = newName;
    email.value = newEmail;
    phone.value = newPhone;
    // Nanti bisa ditambahkan HTTP PUT ke backend jika ingin disimpan permanen ke SQLite
  }

  void updateAddress(String newLabel, String newDetail) {
    labelAlamat.value = newLabel;
    detailAlamat.value = newDetail;
  }
}