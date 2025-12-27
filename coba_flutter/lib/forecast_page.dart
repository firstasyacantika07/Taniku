import 'package:flutter/material.dart';
import 'services/weather_service.dart';

// Konstanta Warna Tema
const Color _darkGreen = Color(0xFF385E38);
const Color _white = Colors.white;

class ForecastPage extends StatefulWidget {
  const ForecastPage({super.key});

  @override
  State<ForecastPage> createState() => _ForecastPageState();
}

class _ForecastPageState extends State<ForecastPage> {
  Map<String, dynamic> _forecastData = {}; 
  bool _isLoading = true;
  String? _error;
  String? _selectedWilayah; 

  @override
  void initState() {
    super.initState();
    _fetchForecastData();
  }

  Future<void> _fetchForecastData() async {
    if (!mounted) return;
    
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await WeatherService.fetchWeatherForecast();

      if (response['success'] == true && response['data'] != null) {
        setState(() {
          _forecastData = Map<String, dynamic>.from(response['data']);
          if (_forecastData.isNotEmpty && _selectedWilayah == null) {
            _selectedWilayah = _forecastData.keys.first;
          }
        });
      } else {
        setState(() {
          _error = response['message'] ?? 'Respons API tidak valid.';
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Gagal terhubung ke server: $e';
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prakiraan Cuaca', style: TextStyle(color: _white, fontWeight: FontWeight.bold)),
        backgroundColor: _darkGreen,
        iconTheme: const IconThemeData(color: _white),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _fetchForecastData)
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: _darkGreen))
          : _error != null 
              ? _buildErrorWidget()
              : _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_forecastData.isEmpty) return const Center(child: Text('Data tidak tersedia.'));

    final currentWilayahData = _forecastData[_selectedWilayah];

    return RefreshIndicator(
      onRefresh: _fetchForecastData,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildWilayahDropdown(),
            const SizedBox(height: 20),
            if (currentWilayahData != null) ...[
              _buildSummaryCard(_selectedWilayah!, currentWilayahData),
              const SizedBox(height: 25),
              _buildForecastList(currentWilayahData['forecast']),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildWilayahDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedWilayah,
      items: _forecastData.keys.map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
      onChanged: (val) => setState(() => _selectedWilayah = val),
      decoration: InputDecoration(
        labelText: 'Lokasi Wilayah',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildSummaryCard(String wilayah, Map<String, dynamic> data) {
    final List<dynamic> forecastList = data['forecast'] ?? [];
    if (forecastList.isEmpty) return const Text("Data harian kosong");

    final today = forecastList[0];
    final temp = today['temp']?.toStringAsFixed(1) ?? '--';
    final desc = today['weather'] ?? 'N/A';
    final icon = today['icon'] ?? '01d';

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: _darkGreen,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(wilayah, style: const TextStyle(fontSize: 22, color: _white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Menggunakan fungsi helper untuk icon agar aman
                _buildWeatherIcon(icon, size: 80),
                const SizedBox(width: 10),
                Column(
                  children: [
                    Text('$temp°C', style: const TextStyle(fontSize: 40, color: _white, fontWeight: FontWeight.bold)),
                    Text(desc.toUpperCase(), style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastList(List<dynamic>? forecast) {
    if (forecast == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Prakiraan 5 Hari ke Depan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: forecast.length,
          itemBuilder: (context, index) {
            final day = forecast[index];
            return Card(
              child: ListTile(
                // PERBAIKAN: Membungkus dengan SizedBox agar tidak "consume entire width"
                leading: SizedBox(
                  width: 50,
                  child: _buildWeatherIcon(day['icon'] ?? '01d', size: 40),
                ),
                title: Text(day['date'] ?? '---'),
                subtitle: Text(day['weather'] ?? '---'),
                trailing: Text("${day['temp']}°C", style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            );
          },
        ),
      ],
    );
  }

  // HELPER: Fungsi untuk menangani icon cuaca dan error koneksi gambar
  Widget _buildWeatherIcon(String iconCode, {double size = 50}) {
    return Image.network(
      'https://openweathermap.org/img/wn/$iconCode@2x.png',
      width: size,
      height: size,
      // PERBAIKAN: Menangani error koneksi (HttpException)
      errorBuilder: (context, error, stackTrace) => 
          Icon(Icons.wb_cloudy, color: Colors.grey, size: size),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return SizedBox(
          width: size,
          height: size,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_off, size: 80, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text('Gagal Memuat Data', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(_error ?? '', textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _fetchForecastData,
            icon: const Icon(Icons.replay),
            label: const Text("Coba Lagi"),
            style: ElevatedButton.styleFrom(backgroundColor: _darkGreen, foregroundColor: Colors.white),
          )
        ],
      ),
    );
  }
}