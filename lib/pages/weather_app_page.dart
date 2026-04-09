import 'package:flutter/material.dart';
import 'dart:developer';
import 'package:weather_app/components/forecast_item.dart';
import 'package:weather_app/services/api_service.dart';
import 'package:weather_app/models/weather_api_model.dart';

class WeatherAppPage extends StatefulWidget {
  const WeatherAppPage({super.key});
  @override
  State<WeatherAppPage> createState() => _WeatherAppPageState();
}

class _WeatherAppPageState extends State<WeatherAppPage> {
  final TextEditingController _cityController = TextEditingController();
  WeatherApiResponse? _weatherData;
  bool _isLoading = false;
  String _errorMessage = '';

  final List<Map<String, String>> forcastData = [
    {'time': '09:00', 'temp': '28°C'},
    {'time': '12:00', 'temp': '29°C'},
    {'time': '15:00', 'temp': '28°C'},
    {'time': '18:00', 'temp': '27°C'},
    {'time': '21:00', 'temp': '26°C'},
    {'time': '00:00', 'temp': '25°C'},
    {'time': '03:00', 'temp': '24°C'},
    {'time': '06:00', 'temp': '25°C'},
  ];

  @override
  void initState() {
    super.initState();
    // Load default city weather
    _fetchWeatherData('New York');
  }

  Future<void> _fetchWeatherData(String cityName) async {
    if (cityName.trim().isEmpty) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    log('Fetching weather data for: $cityName');
    
    try {
      final weatherResponse = await ApiService.getWeatherByCity(cityName.trim());
      
      setState(() {
        _isLoading = false;
        if (weatherResponse != null) {
          _weatherData = weatherResponse;
          log('Weather data loaded successfully for ${_weatherData?.name}');
        } else {
          _errorMessage = 'Failed to fetch weather data. Please check the city name.';
          log('Failed to fetch weather data for $cityName');
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: $e';
      });
      log('Error fetching weather data: $e');
    }
  }

  void _onRefresh() {
    if (_weatherData?.name != null) {
      _fetchWeatherData(_weatherData!.name!);
    }
  }

  void _onSearchCity() {
    if (_cityController.text.trim().isNotEmpty) {
      _fetchWeatherData(_cityController.text.trim());
    }
  }

  String _getTemperatureString(double? temp) {
    if (temp == null) return 'N/A';
    return '${temp.round()}°C';
  }

  String _getWeatherIcon(String? weatherMain) {
    switch (weatherMain?.toLowerCase()) {
      case 'clear':
        return '☀️';
      case 'clouds':
        return '☁️';
      case 'rain':
        return '🌧️';
      case 'snow':
        return '❄️';
      case 'thunderstorm':
        return '⛈️';
      case 'drizzle':
        return '🌦️';
      case 'mist':
      case 'fog':
        return '🌫️';
      default:
        return '🌤️';
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Weather App',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: _isLoading ? null : _onRefresh,
              icon: _isLoading 
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(
                    Icons.refresh_rounded,
                    color: Colors.white,
                  ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // City Search Section
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A3E),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cityController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: 'Enter city name...',
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        onSubmitted: (_) => _onSearchCity(),
                      ),
                    ),
                    IconButton(
                      onPressed: _isLoading ? null : _onSearchCity,
                      icon: const Icon(
                        Icons.search,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              // Error Message
              if (_errorMessage.isNotEmpty)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage,
                          style: const TextStyle(color: Colors.red, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),

              if (_errorMessage.isNotEmpty) const SizedBox(height: 16),

              // Main Weather Card
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF4A90E2),
                      Color(0xFF357ABD),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 15,
                      spreadRadius: 1,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Today',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              _weatherData?.name ?? 'Loading...',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getTemperatureString(_weatherData?.main?.temp),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              _weatherData?.weather.isNotEmpty == true 
                                ? _weatherData!.weather.first.description.split(' ').map((word) => 
                                    word[0].toUpperCase() + word.substring(1)).join(' ')
                                : 'Loading...',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            _weatherData?.weather.isNotEmpty == true 
                              ? _getWeatherIcon(_weatherData!.weather.first.main)
                              : '🌤️',
                            style: const TextStyle(fontSize: 48),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Forecast Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A90E2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Hourly Forecast',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: forcastData.length,
                  itemBuilder: (context, index) {
                    final item = forcastData[index];
                    return Container(
                      width: 70, // Fixed width to prevent overflow
                      margin: EdgeInsets.only(
                        right: index == forcastData.length - 1 ? 0 : 8,
                      ),
                      child: ForecastItem(
                        time: item['time']!,
                        temp: item['temp']!,
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Additional Information Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A90E2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Weather Details',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              
              // Weather Details Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildWeatherDetailCard(
                        'Humidity',
                        '${_weatherData?.main?.humidity ?? 0}%',
                        Icons.water_drop_outlined,
                        const Color(0xFF64B5F6),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildWeatherDetailCard(
                        'Wind Speed',
                        '${(_weatherData?.wind?.speed ?? 0).toStringAsFixed(1)} m/s',
                        Icons.air_outlined,
                        const Color(0xFF81C784),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildWeatherDetailCard(
                        'Pressure',
                        '${_weatherData?.main?.pressure ?? 0} hPa',
                        Icons.speed_outlined,
                        const Color(0xFFFFB74D),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherDetailCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A3E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
