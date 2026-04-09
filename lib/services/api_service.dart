import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../models/weather_api_model.dart';

class ApiService {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String _apiKey = 'da184aeede569ed5bc5b3ddf72ed09f3';

  static Future<WeatherApiResponse?> getWeatherByCity(String cityName) async {
    try {
      log('Fetching weather data for city: $cityName');
      
      final url = Uri.parse('$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric');
      log('API URL: $url');
      
      final response = await http.get(url);
      
      log('Response status code: ${response.statusCode}');
      log('Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        log('Parsed JSON data: $jsonData');
        
        final weatherResponse = WeatherApiResponse.fromJson(jsonData);
        log('Successfully parsed weather response for ${weatherResponse.name}');
        
        return weatherResponse;
      } else {
        log('Error: Failed to fetch weather data. Status code: ${response.statusCode}');
        log('Error response: ${response.body}');
        return null;
      }
    } catch (e) {
      log('Exception occurred while fetching weather data: $e');
      return null;
    }
  }
}