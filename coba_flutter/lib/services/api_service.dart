import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Pastikan IP ini sesuai dengan IP Laptop/Server Anda saat ini
  //static const String baseUrl = "http://192.168.0.102:5000";
  static const String baseUrl = "http://10.38.228.102:5000";

  /// LOGIN
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final url = Uri.parse("$baseUrl/api/users/login");
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      ).timeout(const Duration(seconds: 10));

      return jsonDecode(response.body);
    } catch (e) {
      return {"success": false, "message": "Koneksi gagal: $e"};
    }
  }

  /// UPDATE PROFILE
  static Future<Map<String, dynamic>> updateProfile(int userId, Map<String, dynamic> data) async {
    final url = Uri.parse("$baseUrl/api/users/profile/$userId");
    try {
      final response = await http.put(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 10));

      // Jika response bukan JSON (seperti error 500 HTML), tangkap di sini
      if (response.statusCode >= 500) {
        return {"success": false, "message": "Server Error (${response.statusCode})"};
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"success": false, "message": "Kesalahan koneksi: $e"};
    }
  }

  /// REGISTER
  static Future<Map<String, dynamic>> register(
      String username, String email, String password) async {
    final url = Uri.parse("$baseUrl/api/users/add"); 
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "email": email,
          "password": password,
        }),
      ).timeout(const Duration(seconds: 10));
      
      return jsonDecode(response.body);
    } catch (e) {
      return {"success": false, "message": "Gagal terhubung ke server: $e"};
    }
  }
  /// PREDIKSI: Ambil Daftar Wilayah (dari endpoint weather atau wilayah)
static Future<Map<String, dynamic>> fetchWeatherForecast() async {
  final url = Uri.parse("$baseUrl/api/weather/forecast"); // Pastikan ada /api/weather/forecast
  try {
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    print("Response Status: ${response.statusCode}");
    print("Response Body: ${response.body}"); // Cek isi data di debug console
    return jsonDecode(response.body);
  } catch (e) {
    print("Error Koneksi: $e");
    return {"success": false, "message": "Koneksi gagal: $e"};
  }
}

  /// PREDIKSI: Ambil Detail Prediksi Berdasarkan Nama Wilayah
  static Future<Map<String, dynamic>> fetchPrediction(String wilayahNama) async {
    // Endpoint: /api/prediksi/result/<nama_wilayah>
    final url = Uri.parse("$baseUrl/api/prediksi/result/$wilayahNama");
    try {
      final response = await http.get(
        url,
        headers: {"Accept": "application/json"},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode >= 500) {
        return {"success": false, "message": "Server error"};
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"success": false, "message": "Gagal mengambil prediksi: $e"};
    }
  }
}