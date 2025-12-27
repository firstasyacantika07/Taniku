import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  // Gunakan IP Laptop Anda yang aktif
  static const String baseUrl = "http://10.38.228.102:5000";
  //static const String baseUrl = "http://192.168.0.102:5000";

  static Future<Map<String, dynamic>> fetchWeatherForecast() async {
    // sesuai logika di weather_routes.py
    final url = Uri.parse("$baseUrl/api/weather/forecast");

    try {
      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "success": false,
          "message": "Error Server (${response.statusCode})"
        };
      }
    } catch (e) {
      return {
        "success": false,
        "message": "Koneksi gagal: $e"
      };
    }
  }
}