import 'package:flutter/material.dart';
import 'services/api_service.dart'; // Import ApiService

// Konstanta Warna
const Color _darkGreen = Color(0xFF385E38);
const Color _lightGreenGray = Color(0xFFC7D3C7);
const Color _white = Colors.white;

// =========================================================================
// WIDGET PEMBANTU: Input Field yang sudah disesuaikan
// =========================================================================

Widget _buildInputField({
  required TextEditingController controller,
  required String labelText,
  required IconData icon,
  bool isPassword = false,
  String? Function(String?)? validator,
}) {
  return TextFormField(
    controller: controller,
    obscureText: isPassword,
    style: const TextStyle(color: _darkGreen),
    validator: validator,
    decoration: InputDecoration(
      labelText: labelText,
      prefixIcon: Icon(icon, color: _darkGreen),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _lightGreenGray, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _darkGreen, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
      ),
    ),
  );
}

// =========================================================================
// MAIN WIDGET: Register Page
// =========================================================================

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  String _errorMessage = '';

  // Helper untuk menampilkan Snackbar
  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      // Validasi konfirmasi password
      if (_passwordController.text != _confirmPasswordController.text) {
        setState(() {
          _errorMessage = 'Konfirmasi password tidak cocok.';
        });
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = '';
      });

      try {
        final response = await ApiService.register(
          _usernameController.text.trim(),
          _emailController.text.trim(),
          _passwordController.text,
        );

        // Kasus Sukses
        if (response['success'] == true) {
          _showSnackbar('Registrasi Berhasil! Silakan masuk.');
          // Navigasi kembali ke halaman Login (rute '/')
          Navigator.pop(context); 
        } else {
          // Kasus Gagal (misal: username/email sudah terdaftar)
          setState(() {
            _errorMessage = response['message'] ?? 'Registrasi gagal. Silakan coba lagi.';
          });
        }
      } catch (e) {
        setState(() {
          _errorMessage = 'Terjadi kesalahan: $e';
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _white,
      appBar: AppBar(
        title: const Text('Daftar Akun Baru'),
        backgroundColor: _darkGreen,
        foregroundColor: _white,
        elevation: 0,
      ),
      body: Center(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Buat Akun TaniKu Anda',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _darkGreen,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Input Username
                    _buildInputField(
                      controller: _usernameController,
                      labelText: 'Username',
                      icon: Icons.person,
                      validator: (value) => value == null || value.isEmpty ? 'Username tidak boleh kosong.' : null,
                    ),
                    const SizedBox(height: 20),

                    // Input Email
                    _buildInputField(
                      controller: _emailController,
                      labelText: 'Email',
                      icon: Icons.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Email tidak boleh kosong.';
                        if (!value.contains('@')) return 'Format email tidak valid.';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // Input Password
                    _buildInputField(
                      controller: _passwordController,
                      labelText: 'Password',
                      icon: Icons.lock,
                      isPassword: true,
                      validator: (value) => value == null || value.length < 6 ? 'Password minimal 6 karakter' : null,
                    ),
                    const SizedBox(height: 20),

                    // Input Konfirmasi Password
                    _buildInputField(
                      controller: _confirmPasswordController,
                      labelText: 'Konfirmasi Password',
                      icon: Icons.lock_open,
                      isPassword: true,
                      validator: (value) => value == null || value.length < 6 ? 'Password minimal 6 karakter' : null,
                    ),
                    const SizedBox(height: 50.0),

                    // Pesan Error
                    if (_errorMessage.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20, top: 10),
                        child: Text(
                          _errorMessage,
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      
                    // Tombol Register
                    ElevatedButton(
                      onPressed: _isLoading ? null : _register, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _darkGreen,
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(color: _white, strokeWidth: 3),
                              )
                          : const Text(
                                'REGISTER', 
                                style: TextStyle(
                                  fontSize: 20.0,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                    const SizedBox(height: 40.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}