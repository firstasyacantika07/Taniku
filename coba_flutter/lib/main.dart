import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Pages
import 'login_page.dart';
import 'register_page.dart';
import 'home_page.dart';
import 'forecast_page.dart';
import 'notification_page.dart';
import 'scan_page.dart';
import 'prediction_page.dart';
import 'sensor_page.dart';
import 'settings_page.dart';
import 'create_post_page.dart';
import 'post_detail_page.dart';
import 'edit_profile_page.dart';
import 'change_password_page.dart';

// Import Provider & Model
import 'services/auth_provider.dart'; 
import 'user_profile.dart'; 

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaniKu App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF385E38)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/notification': (context) => const NotificationPage(),
        '/forecast': (context) => const ForecastPage(),
        '/scan': (context) => const ScanPage(),
        '/prediction': (context) => const PredictionPage(),
        '/sensor': (context) => const SensorPage(),
        '/settings': (context) => const SettingsPage(),
        '/create_post': (context) => const CreatePostPage(),
        '/change_password': (context) => const ChangePasswordPage(),
        
        '/post_detail': (context) {
          final post = ModalRoute.of(context)!.settings.arguments;
          return PostDetailPage(post: post as dynamic);
        },
        
        '/edit_profile': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          if (args is UserProfile) {
            return EditProfilePage(initialProfile: args);
          }
          final fallback = Provider.of<AuthProvider>(context, listen: false).userProfile;
          return EditProfilePage(initialProfile: fallback!);
        },
      },
    );
  }
}