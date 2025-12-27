// Frontend/lib/services/constants.dart

class ApiConstants {
  // Base URL API server (sesuaikan dengan IP Flask Anda)
  // Ini adalah IP murni tanpa '/api'
  static const String BASE_URL = 'http://10.38.228.102:5000';
  //static const String BASE_URL = 'http://192.168.0.102:5000';
  
  // Prefix API
  static const String API_PREFIX = '/api';

  // --- Endpoint Khusus ---

  // AuthProvider Endpoints (Misalnya: /api/users/login)
  static const String USER_LOGIN_ENDPOINT = '/users/login'; 
  static const String USER_CHANGE_PASSWORD_ENDPOINT = '/users/change_password'; 
  
  // ApiService Endpoints (Misalnya: /api/login, /api/register)
  static const String API_LOGIN_ENDPOINT = '/login'; 
  static const String API_REGISTER_ENDPOINT = '/register'; 
  
  // Weather Endpoint (Misalnya: /api/weather/weather-auto)
  static const String WEATHER_FORECAST_ENDPOINT = '/weather/weather-auto';
}