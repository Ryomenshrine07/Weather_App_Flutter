import 'package:flutter/material.dart';
import 'package:weather_app/pages/weather_app_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      home: const WeatherAppPage(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          brightness: Brightness.dark,
        ),
      ).copyWith(
        appBarTheme: AppBarTheme(),
      ),
    );
  }
}
