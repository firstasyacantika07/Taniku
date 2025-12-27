import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'services/api_service.dart';

class PredictionPage extends StatefulWidget {
  const PredictionPage({super.key});

  @override
  State<PredictionPage> createState() => _PredictionPageState();
}

class _PredictionPageState extends State<PredictionPage> {
  String? _selectedWilayah;
  bool _isLoading = false;
  String? _error;

  String _predictionStatus = "--";
  String _yieldEstimate = "0";
  String _message = "Pilih wilayah untuk melihat prediksi";
  List<Map<String, dynamic>> _graphicData = [];

  final List<String> _wilayahList = [
    "Balerejo", "Dagangan", "Dolopo", "Geger", 
    "Gemarang", "Jiwan", "Mejayan", "Pilangkenceng", "Saradan"
  ];

  Future<void> _getPrediction() async {
    if (_selectedWilayah == null) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.fetchPrediction(_selectedWilayah!);
      
      // Debug print untuk melihat struktur data asli di console
      debugPrint("API Response: $response");

      if (response['success'] == true) {
        // Ambil data dari 'data' jika dibungkus, atau langsung dari response
        final dynamic rawData = response['data'] ?? response;

        setState(() {
          // Mapping Status: Mencoba status_panen, jika tidak ada pakai status
          _predictionStatus = (rawData['status_panen'] ?? rawData['status'] ?? "N/A").toString();
          
          // Mapping Yield: Mencoba yield_estimate, jika tidak ada pakai yield
          _yieldEstimate = (rawData['yield_estimate'] ?? rawData['yield'] ?? "0").toString();
          
          _message = rawData['message'] ?? "Data berhasil dimuat";
          
          // Mapping Grafik
          var graph = rawData['graphic_data'] ?? rawData['grafik'] ?? [];
          _graphicData = List<Map<String, dynamic>>.from(graph);
        });
      } else {
        setState(() => _error = response['message'] ?? "Gagal memuat data");
      }
    } catch (e) {
      setState(() => _error = "Koneksi Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Prediksi Hasil Panen", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF385E38),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Lokasi Lahan", 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            _buildDropdown(),
            const SizedBox(height: 25),
            
            if (_isLoading)
              const Center(child: Padding(
                padding: EdgeInsets.only(top: 50),
                child: CircularProgressIndicator(color: Color(0xFF385E38)),
              ))
            else if (_error != null)
              _buildErrorWidget()
            else
              _buildResultContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: const Text("Pilih Wilayah"),
          value: _selectedWilayah,
          items: _wilayahList.map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
          onChanged: (val) {
            setState(() => _selectedWilayah = val);
            _getPrediction();
          },
        ),
      ),
    );
  }

  Widget _buildResultContent() {
    // Logika warna dinamis
    bool isOptimal = _predictionStatus.toLowerCase() == "optimal";
    Color cardColor = isOptimal ? Colors.green[50]! : (_predictionStatus == "N/A" ? Colors.grey[200]! : Colors.orange[50]!);
    Color textColor = isOptimal ? Colors.green[800]! : (_predictionStatus == "N/A" ? Colors.grey[600]! : Colors.orange[800]!);

    return Column(
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          color: cardColor,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text("Status Prediksi", style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 5),
                Text(_predictionStatus, 
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor)),
                const Divider(height: 30),
                Text(_message, textAlign: TextAlign.center, 
                  style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: Colors.black87)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildInfoCard("Estimasi Hasil", "$_yieldEstimate Ton / Ha", Icons.analytics),
        const SizedBox(height: 25),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text("Tren Simulasi Hasil", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        const SizedBox(height: 12),
        
        Container(
          height: 300,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
          ),
          child: _graphicData.isEmpty 
            ? const Center(child: Text("Data grafik tidak tersedia"))
            : SfCartesianChart(
                primaryXAxis: const CategoryAxis(),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <CartesianSeries<Map<String, dynamic>, String>>[
                  SplineSeries<Map<String, dynamic>, String>(
                    dataSource: _graphicData,
                    xValueMapper: (Map<String, dynamic> data, _) => data['month']?.toString() ?? '',
                    yValueMapper: (Map<String, dynamic> data, _) => data['yield'] ?? 0,
                    name: 'Hasil Panen',
                    color: const Color(0xFF385E38),
                    markerSettings: const MarkerSettings(isVisible: true),
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                  ),
                ],
              ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF385E38).withOpacity(0.1),
            child: Icon(icon, color: const Color(0xFF385E38)),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.cloud_off, color: Colors.red, size: 50),
          const SizedBox(height: 10),
          Text(_error ?? "Terjadi kesalahan", textAlign: TextAlign.center),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _getPrediction, 
            child: const Text("Coba Lagi")
          ),
        ],
      ),
    );
  }
}