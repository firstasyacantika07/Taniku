import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Menambahkan properti title secara eksplisit
        title: const Text(
          'Notifikasi',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF385E38),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // PERBAIKAN: Pastikan menggunakan properti 'body:' 
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Belum ada notifikasi saat ini.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Kami akan memberi tahu Anda jika ada info terbaru.',
              style: TextStyle(fontSize: 14, color: Colors.blueGrey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}