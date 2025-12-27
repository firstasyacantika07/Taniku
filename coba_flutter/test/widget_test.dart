// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

// Pastikan import ini sesuai dengan nama project Anda
import 'package:coba_flutter/main.dart'; 
import 'package:coba_flutter/services/auth_provider.dart';

void main() {
  testWidgets('Aplikasi harus bisa di-build tanpa error', (WidgetTester tester) async {
    
    // Karena MyApp sekarang tidak menerima parameter initialAuthProvider,
    // Kita cukup membungkusnya dengan ChangeNotifierProvider di dalam test
    // jika ingin melakukan simulasi state tertentu.
    
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verifikasi bahwa aplikasi berhasil dirender (mencari MaterialApp)
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // Verifikasi sederhana mencari teks 'TaniKu' atau 'LOGIN' yang ada di LoginPage
    expect(find.textContaining('TaniKu'), findsWidgets);
  });
}