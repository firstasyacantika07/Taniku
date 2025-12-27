// lib/user_profile.dart

class UserProfile {
  final int id;
  final String username;
  final String email;
  final String fullName;
  final String phoneNumber;
  final String address;
  final String profileImageUrl;
  final String role;
  final String status;

  UserProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.address,
    required this.profileImageUrl,
    required this.role,
    required this.status,
  });

  // Factory constructor untuk membuat objek dari JSON (respons API)
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    // Catatan penting: Kunci JSON ('id', 'username', dll.) harus sama persis
    // dengan kunci yang dikirimkan oleh API Flask Anda di dalam objek 'user_info'.

    // 1. Ambil ID dengan aman
    final int safeId = (json['id'] is int) ? json['id'] : 0;
    
    // 2. Ambil string dengan aman: Jika null/hilang, gunakan nilai default 'N/A' atau URL default
    final String safeUsername = json['username'] as String? ?? 'N/A';
    final String safeEmail = json['email'] as String? ?? 'N/A';

    return UserProfile(
      id: safeId,
      username: safeUsername,
      email: safeEmail,
      
      // Menggunakan kunci JSON yang sama dengan yang Anda definisikan:
      fullName: json['full_name'] as String? ?? 'N/A', 
      phoneNumber: json['telp'] as String? ?? 'N/A',
      address: json['address'] as String? ?? 'N/A',
      profileImageUrl: json['profile_image_url'] as String? ?? 'https://i.pravatar.cc/150?img=default',
      role: json['role'] as String? ?? 'user',
      status: json['status'] as String? ?? 'active',
    );
  }

  // Metode untuk membuat salinan objek dengan data yang diperbarui (digunakan di EditProfilePage)
  UserProfile copyWith({
    String? email,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? profileImageUrl,
  }) {
    return UserProfile(
      id: id,
      username: username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role,
      status: status,
    );
  }
}