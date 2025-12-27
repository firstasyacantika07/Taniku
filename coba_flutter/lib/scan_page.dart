// lib/scan_page.dart

import 'package:flutter/material.dart';
import 'dart:io'; 
// KOREKSI: Tambahkan import untuk ImagePicker yang menyediakan ImageSource
import 'package:image_picker/image_picker.dart'; 

// Konstanta Warna (Ambil dari home_page.dart)
const Color _darkGreen = Color(0xFF385E38);
const Color _lightGreen = Color(0xFF5BA85B);
const Color _white = Colors.white;

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  // CATATAN: File? _image ini harusnya menggunakan XFile? jika menggunakan ImagePicker
  // Namun, karena ini masih simulasi, kita pertahankan File? dan kita biarkan ImagePicker tidak dipanggil

  File? _image;
  String _result = 'Belum ada hasil deteksi.';
  bool _isProcessing = false;

  // Final ImagePicker _picker = ImagePicker(); // Jika Anda ingin mengimplementasikan fungsi picker

  // Fungsi simulasi untuk mengambil gambar
  // KOREKSI: ImageSource sekarang sudah terdefinisi karena adanya import
  Future<void> _pickImage(ImageSource source) async {
    // Simulasi proses pengambilan gambar dan deteksi
    setState(() {
      _isProcessing = true;
      _image = null; // Reset gambar
      _result = 'Sedang memproses gambar...';
    });
    
    // Simulasi delay proses AI
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      // Simulasi hasil
      // Jika Anda menggunakan ImagePicker, di sini Anda akan mengambil hasilnya:
      // final pickedFile = await _picker.pickImage(source: source);
      // if (pickedFile != null) { _image = File(pickedFile.path); }

      _image = null; // Asumsikan gambar sudah diupload/diproses
      _result = 'Penyakit Terdeteksi: Bercak Daun (Mild)';
      _isProcessing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deteksi Penyakit', style: TextStyle(color: _white)),
        backgroundColor: _darkGreen,
        iconTheme: const IconThemeData(color: _white),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Area Tampilan Gambar
              Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: _darkGreen, width: 2),
                ),
                alignment: Alignment.center,
                child: _isProcessing
                    ? const CircularProgressIndicator(color: _darkGreen)
                    : (_image != null
                        // CATATAN: Jika _image tidak null, tampilkan gambar
                        ? Image.file(_image!, fit: BoxFit.cover)
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt, size: 50, color: Colors.grey[600]),
                              const SizedBox(height: 10),
                              Text('Ambil atau Pilih Gambar Daun', style: TextStyle(color: Colors.grey[600])),
                            ],
                          )),
              ),
              const SizedBox(height: 30),

              // Tombol Aksi
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      // ImageSource.camera sekarang terdefinisi
                      onPressed: _isProcessing ? null : () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.photo_camera),
                      label: const Text('Kamera'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _lightGreen,
                        foregroundColor: _white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton.icon(
                      // ImageSource.gallery sekarang terdefinisi
                      onPressed: _isProcessing ? null : () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Galeri'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _darkGreen,
                        foregroundColor: _white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Hasil Deteksi
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Hasil Analisis:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _darkGreen)),
                      const SizedBox(height: 10),
                      Text(_result, style: TextStyle(fontSize: 16, color: _result.contains('Terdeteksi') ? Colors.red : Colors.black87)),
                    ],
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