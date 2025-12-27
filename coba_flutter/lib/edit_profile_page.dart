// lib/edit_profile_page.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'services/auth_provider.dart';
import 'user_profile.dart';

class EditProfilePage extends StatefulWidget {
  final UserProfile initialProfile;

  const EditProfilePage({
    super.key,
    required this.initialProfile,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController _usernameController;
  late TextEditingController _emailController;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;

  File? _pickedImage;
  bool _isLoading = false;

  // Theme Color
  final Color _primaryColor = const Color(0xFF385E38);

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data awal dari profil user
    _usernameController = TextEditingController(text: widget.initialProfile.username);
    _emailController = TextEditingController(text: widget.initialProfile.email);
    _fullNameController = TextEditingController(text: widget.initialProfile.fullName);
    _phoneController = TextEditingController(text: widget.initialProfile.phoneNumber);
    _addressController = TextEditingController(text: widget.initialProfile.address);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  /// Fungsi untuk mengambil gambar dari galeri
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );

    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  /// Fungsi untuk menyimpan perubahan ke server melalui AuthProvider
  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      // Memanggil fungsi updateProfile di AuthProvider
      await authProvider.updateProfile(
        fullName: _fullNameController.text.trim(),
        email: _emailController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        address: _addressController.text.trim(),
        profileImage: _pickedImage, 
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil diperbarui!')),
      );
      
      // Kembali ke halaman sebelumnya (ProfilePage)
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal: ${e.toString().replaceAll('Exception:', '')}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildProfilePictureStack(),
              const SizedBox(height: 30),

              _buildTextField(
                controller: _usernameController,
                label: 'Username',
                icon: Icons.alternate_email,
                readOnly: true, 
              ),
              const SizedBox(height: 15),

              _buildTextField(
                controller: _fullNameController,
                label: 'Nama Lengkap',
                icon: Icons.person,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nama lengkap wajib diisi.' : null,
              ),
              const SizedBox(height: 15),

              _buildTextField(
                controller: _emailController,
                label: 'Email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Email wajib diisi.';
                  if (!value.contains('@')) return 'Format email tidak valid.';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              _buildTextField(
                controller: _phoneController,
                label: 'Nomor Telepon',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value != null && value.length < 10 ? 'Nomor telepon minimal 10 digit.' : null,
              ),
              const SizedBox(height: 15),

              _buildTextField(
                controller: _addressController,
                label: 'Alamat',
                icon: Icons.location_on,
                maxLines: 3,
              ),
              const SizedBox(height: 30),

              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePictureStack() {
    final ImageProvider imageProvider;
    if (_pickedImage != null) {
      imageProvider = FileImage(_pickedImage!);
    } else if (widget.initialProfile.profileImageUrl.isNotEmpty) {
      imageProvider = NetworkImage(widget.initialProfile.profileImageUrl);
    } else {
      imageProvider = const AssetImage('assets/images/default_avatar.png'); // Ganti sesuai aset Anda
    }

    return Stack(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: imageProvider,
          backgroundColor: Colors.grey.shade300,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: _isLoading ? null : _pickImage,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: _primaryColor,
              child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton.icon(
      onPressed: _isLoading ? null : _saveProfile,
      icon: _isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            )
          : const Icon(Icons.save),
      label: Text(_isLoading ? 'Menyimpan...' : 'Simpan Perubahan'),
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 2,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
    bool readOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: _primaryColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        filled: readOnly,
        fillColor: readOnly ? Colors.grey.shade100 : Colors.white,
      ),
    );
  }
}