import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Services & Models
import 'services/auth_provider.dart';
import 'services/weather_service.dart';
import 'user_profile.dart';

// Pages
import 'notification_page.dart';
import 'forum_page.dart';
import 'profile_page.dart';
import 'forecast_page.dart';
import 'sensor_page.dart';
import 'settings_page.dart';
import 'prediction_page.dart';
import 'scan_page.dart';

// =========================
// KONSTANTA STYLE
// =========================
const Color _darkGreen = Color(0xFF1E331E);
const Color _primaryGreen = Color(0xFF386B38);
const Color _bgLight = Color(0xFFF9FBF9);
const Color _white = Colors.white;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const _HomeContent(),
    const NotificationPage(),
    const ForumPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: _pages[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: _white,
        border: Border(top: BorderSide(color: Colors.grey.shade100, width: 1)),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _primaryGreen,
        unselectedItemColor: Colors.grey.shade400,
        backgroundColor: _white,
        elevation: 0,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_rounded), label: 'Notif'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_rounded), label: 'Forum'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
        ],
      ),
    );
  }
}

// =========================
// KONTEN UTAMA BERANDA
// =========================
class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<AuthProvider>(context).userProfile;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // 1. HEADER & APP BAR
        _buildSliverAppBar(profile),

        // 2. BODY CONTENT
        SliverToBoxAdapter(
          child: Transform.translate(
            offset: const Offset(0, -30),
            child: Container(
              decoration: const BoxDecoration(
                color: _bgLight,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildQuickStats(),
                    const SizedBox(height: 32),
                    const Text(
                      "Layanan Utama",
                      style: TextStyle(
                        fontSize: 19, 
                        fontWeight: FontWeight.w900, 
                        color: _darkGreen
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _FeatureGrid(),
                    const SizedBox(height: 30),
                    _buildPromoBanner(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- WIDGET HELPER ---

  Widget _buildSliverAppBar(dynamic profile) {
    return SliverAppBar(
      expandedHeight: 220.0,
      pinned: true,
      elevation: 0,
      stretch: true,
      backgroundColor: _darkGreen,
      title: const Text("TaniKu", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [_darkGreen, _primaryGreen],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -20,
                child: CircleAvatar(
                  radius: 100, 
                  backgroundColor: _white.withValues(alpha: 0.05)
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 80, 25, 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        _buildAvatar(profile?.profileImageUrl),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Selamat Pagi,",
                                style: TextStyle(color: _white.withValues(alpha: 0.7), fontSize: 14),
                              ),
                              Text(
                                profile?.username ?? 'Petani Cerdas',
                                style: const TextStyle(
                                  color: _white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.qr_code_scanner_rounded, color: _white),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildAvatar(String? url) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _white.withValues(alpha: 0.3), width: 2),
      ),
      child: CircleAvatar(
        radius: 35,
        backgroundColor: _white.withValues(alpha: 0.1),
        backgroundImage: NetworkImage(url ?? 'https://i.pravatar.cc/150?img=1'),
      ),
    );
  }

  Widget _buildQuickStats() {
    return FutureBuilder<Map<String, dynamic>>(
      future: WeatherService.fetchWeatherForecast(),
      builder: (context, snapshot) {
        String suhu = "--";
        String kondisi = "Memuat...";
        String lembab = "--";
        String tglPanen = "12 Ags"; 

        if (snapshot.connectionState == ConnectionState.done && snapshot.hasData) {
          final response = snapshot.data!;
          if (response['success'] == true && response['data'] != null) {
            final firstWilayahKey = response['data'].keys.first;
            final firstData = response['data'][firstWilayahKey];
            final today = firstData['forecast'][0];

            suhu = "${today['temp'].toStringAsFixed(0)}°C";
            kondisi = today['weather'] ?? "Cerah";
            lembab = "82%"; 
          }
        }

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          decoration: BoxDecoration(
            color: _white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(Icons.wb_cloudy_rounded, suhu, kondisi),
              _divider(),
              _statItem(Icons.water_drop_rounded, lembab, "Lembab"),
              _divider(),
              _statItem(Icons.agriculture_rounded, tglPanen, "Panen"),
            ],
          ),
        );
      },
    );
  }

  Widget _statItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: _primaryGreen, size: 22),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: _darkGreen)),
        Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _divider() => Container(height: 30, width: 1, color: Colors.grey.shade100);

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [Colors.orange.shade300, Colors.orange.shade500]),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Tips Hari Ini", style: TextStyle(color: _white, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text(
                  "Gunakan pupuk organik untuk hasil tanah lebih subur.",
                  style: TextStyle(color: _white, fontSize: 12),
                ),
              ],
            ),
          ),
          Icon(Icons.lightbulb_outline, color: _white, size: 40),
        ],
      ),
    );
  }
}

// =========================
// GRID FITUR UTAMA
// =========================
class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> features = [
      {"title": "Prediksi", "icon": Icons.analytics_rounded, "page": const PredictionPage()},
      {"title": "Cuaca", "icon": Icons.cloud_rounded, "page": const ForecastPage()},
      {"title": "Sensor", "icon": Icons.sensors_rounded, "page": const SensorPage()},
      {"title": "Scan Hama", "icon": Icons.document_scanner_rounded, "page": const ScanPage()},
      {"title": "Forum", "icon": Icons.groups_rounded, "page": const ForumPage()},
      {"title": "Pengaturan", "icon": Icons.settings_rounded, "page": const SettingsPage()},
    ];

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: features.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final f = features[index];
        return InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => Navigator.push(
            context, 
            MaterialPageRoute(builder: (_) => f["page"] as Widget)
          ),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(f["icon"] as IconData, size: 30, color: _primaryGreen),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                f["title"] as String,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _darkGreen),
              ),
            ],
          ),
        );
      },
    );
  }
}