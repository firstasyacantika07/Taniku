import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import '../user_profile.dart';

class AuthProvider extends ChangeNotifier {
  // === KONFIGURASI API ===
  final String _baseUrl = 'http://10.38.228.102:5000/api';
  //final String _baseUrl = 'http://192.168.0.102:5000/api';

  String? _authToken;
  UserProfile? _userProfile;
  bool _isLoggedIn = false;

  // Getters
  String? get authToken => _authToken;
  UserProfile? get userProfile => _userProfile;
  bool get isLoggedIn => _isLoggedIn;

  // Set data setelah login
  void setAuthData(String token, Map<String, dynamic> userInfo) {
    _authToken = token;
    _userProfile = UserProfile.fromJson(userInfo);
    _isLoggedIn = true;
    notifyListeners();
  }

  // --- 1. LOGIN ---
  Future<void> login(String username, String password) async {
    final url = Uri.parse('$_baseUrl/users/login');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'username': username, 'password': password}),
      );

      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        setAuthData(data['token'] ?? 'dummy-token', data['user_info']);
      } else {
        throw Exception(data['message'] ?? 'Login Gagal');
      }
    } catch (e) {
      throw Exception('Kesalahan Koneksi: $e');
    }
  }

  // --- 2. UPDATE PROFIL (Sesuai rute /profile/<id>) ---
  Future<void> updateProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String address,
    File? profileImage,
  }) async {
    if (_userProfile == null) throw Exception("Sesi berakhir");

    // URL disesuaikan dengan Flask: /api/users/profile/24
    final url = Uri.parse('$_baseUrl/users/profile/${_userProfile!.id}');
    
    try {
      var request = http.MultipartRequest('PUT', url);
      
      request.headers['Authorization'] = 'Bearer $_authToken';
      request.fields['full_name'] = fullName;
      request.fields['email'] = email;
      request.fields['telp'] = phoneNumber; // Key 'telp' sesuai database
      request.fields['address'] = address;

      if (profileImage != null) {
        request.files.add(
          await http.MultipartFile.fromPath('profile_image', profileImage.path)
        );
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        if (data['user_info'] != null) {
          _userProfile = UserProfile.fromJson(data['user_info']);
          notifyListeners();
        }
      } else {
        throw Exception(data['message'] ?? 'Gagal memperbarui profil');
      }
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // --- 3. UBAH KATA SANDI ---
  Future<void> changePassword({required String oldPassword, required String newPassword}) async {
    if (_userProfile == null) throw Exception("Sesi berakhir, silakan login ulang");

    final url = Uri.parse('$_baseUrl/users/change-password/${_userProfile!.id}');
    
    try {
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_authToken'
        },
        body: json.encode({
          'old_password': oldPassword,
          'new_password': newPassword
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? 'Gagal mengubah kata sandi');
      }
      notifyListeners();
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // --- 4. LOGOUT ---
  void logout() {
    _authToken = null;
    _userProfile = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}