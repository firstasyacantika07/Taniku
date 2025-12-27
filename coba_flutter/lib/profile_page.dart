// lib/profile_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_provider.dart';           
import 'user_profile.dart';            
import 'edit_profile_page.dart';       

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final Color _primaryColor = const Color(0xFF385E38);

  void _navigateToEditProfile(BuildContext context, UserProfile profile) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(initialProfile: profile),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final profile = authProvider.userProfile;

        if (profile == null) {
          return Scaffold( 
            appBar: AppBar(
              title: const Text("Profil Pengguna"), 
              backgroundColor: _primaryColor, 
              foregroundColor: Colors.white,
            ),
            body: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text("Memuat data profil..."),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text("Profil Pengguna", style: TextStyle(color: Colors.white)),
            backgroundColor: _primaryColor,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () => _navigateToEditProfile(context, profile),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(profile),
                const SizedBox(height: 20),
                _buildProfileInfo(profile),
                const SizedBox(height: 20),
                _buildActionButton(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(UserProfile profile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(profile.profileImageUrl),
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: 15),
          Text(
            profile.fullName,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(
            "@${profile.username}",
            style: TextStyle(
              // PERBAIKAN: Menggunakan withAlpha untuk menghindari deprecated member
              color: Colors.white.withAlpha(200),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileInfo(UserProfile profile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 2,
        child: Column(
          children: [
            _buildInfoTile(Icons.email, "Email", profile.email),
            const Divider(height: 1),
            _buildInfoTile(Icons.phone, "Nomor Telepon", profile.phoneNumber),
            const Divider(height: 1),
            _buildInfoTile(Icons.location_on, "Alamat", profile.address),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: _primaryColor),
      title: Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      subtitle: Text(
        subtitle, 
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false); 
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.lock_outline, color: Colors.blueGrey),
            title: const Text("Ubah Kata Sandi"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.pushNamed(context, '/change_password');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Keluar", style: TextStyle(color: Colors.red)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
            onTap: () {
              // PERBAIKAN: Jangan pakai await jika logout() di provider bertipe void
              authProvider.logout(); 

              // PERBAIKAN: Guard check 'mounted' untuk keamanan konteks navigasi
              if (!context.mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logout Berhasil!')),
              );

              // Menghapus semua tumpukan halaman dan kembali ke login (rute '/')
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}