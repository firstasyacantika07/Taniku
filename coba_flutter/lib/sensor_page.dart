// lib/sensor_page.dart

import 'package:flutter/material.dart';

// Konstanta Warna (Ambil dari home_page.dart)
const Color _darkGreen = Color(0xFF385E38);
const Color _white = Colors.white;
const Color _lightGreen = Color(0xFF5BA85B);
const Color _lightBackground = Color(0xFFF0F4F8);

class SensorPage extends StatelessWidget {
  const SensorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _lightBackground,
      appBar: AppBar(
        title: const Text('Laporan Sensor', style: TextStyle(color: _white)),
        backgroundColor: _darkGreen,
        iconTheme: const IconThemeData(color: _white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const <Widget>[
          // Judul Utama
          Text('Data Real-Time Lahan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _darkGreen)),
          SizedBox(height: 15),

          // Grid Data Sensor
          _SensorGrid(),
          SizedBox(height: 30),

          // Detail Data & Grafis (Simulasi)
          Text('Tren Data 24 Jam Terakhir', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _darkGreen)),
          SizedBox(height: 15),
          
          _TrendCard(
            title: 'Suhu Udara',
            value: '29°C',
            icon: Icons.thermostat,
            color: Colors.orange,
            trend: 'Naik 0.5°C',
          ),
          _TrendCard(
            title: 'Kelembaban Tanah',
            value: '55%',
            icon: Icons.opacity,
            color: Colors.blue,
            trend: 'Stabil',
          ),
          _TrendCard(
            title: 'pH Tanah',
            value: '6.5',
            icon: Icons.science,
            color: _lightGreen,
            trend: 'Ideal',
          ),
        ],
      ),
    );
  }
}

class _SensorGrid extends StatelessWidget {
  const _SensorGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        _SensorCard(
          title: 'Suhu',
          value: '29°C',
          icon: Icons.thermostat,
          color: Colors.deepOrange,
        ),
        _SensorCard(
          title: 'Kelembaban',
          value: '55%',
          icon: Icons.opacity,
          color: Colors.lightBlue,
        ),
        _SensorCard(
          title: 'pH Tanah',
          value: '6.5',
          icon: Icons.science,
          color: _lightGreen,
        ),
        _SensorCard(
          title: 'Cahaya',
          value: '800 lux',
          icon: Icons.wb_sunny,
          color: Colors.amber,
        ),
      ],
    );
  }
}

class _SensorCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SensorCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 35, color: color),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _darkGreen)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TrendCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  const _TrendCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: color, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(trend, style: TextStyle(color: trend == 'Stabil' || trend == 'Ideal' ? _darkGreen : Colors.red)),
        trailing: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _darkGreen)),
        onTap: () {

        },
      ),
    );
  }
}