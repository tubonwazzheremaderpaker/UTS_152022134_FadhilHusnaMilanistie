import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// --- DATA MODELS ---
class WeatherData {
  final String location;
  final String date;
  final String temperature;
  final String weatherIcon;
  final String description;
  final String precipitation;
  final String humidity;
  final String windSpeed;

  WeatherData({
    required this.location,
    required this.date,
    required this.temperature,
    required this.weatherIcon,
    required this.description,
    required this.precipitation,
    required this.humidity,
    required this.windSpeed,
  });
}

class HourlyForecast {
  final String time;
  final String icon;
  final String temperature;

  HourlyForecast({required this.time, required this.icon, required this.temperature});
}

// --- MAIN PAGE WIDGET ---
class CuacaPage extends StatefulWidget {
  const CuacaPage({super.key});

  @override
  State<CuacaPage> createState() => _CuacaPageState();
}

class _CuacaPageState extends State<CuacaPage> {
  late WeatherData _weatherData;
  late List<HourlyForecast> _hourlyForecasts;
  int _selectedHourIndex = 1; // To track the selected hourly forecast

  @override
  void initState() {
    super.initState();

    // Using a simple date format because the 'intl' package is missing.
    final now = DateTime.now();
    final simpleDate = "${now.day}/${now.month}/${now.year}";

    _weatherData = WeatherData(
      location: 'Bandung, Indonesia',
      date: simpleDate,
      temperature: '22',
      weatherIcon: 'assets/icons/mostly_clear.png',
      description: 'Mostly Clear',
      precipitation: '30%',
      humidity: '20%',
      windSpeed: '12 km/h',
    );

    _hourlyForecasts = [
      HourlyForecast(time: '01:00', icon: 'assets/icons/sunny.png', temperature: '15°'),
      HourlyForecast(time: '02:00', icon: 'assets/icons/sunny.png', temperature: '15°'),
      HourlyForecast(time: '03:00', icon: 'assets/icons/cloudy.png', temperature: '14°'),
      HourlyForecast(time: '04:00', icon: 'assets/icons/partly_cloudy.png', temperature: '15°'),
      HourlyForecast(time: '05:00', icon: 'assets/icons/sunny.png', temperature: '17°'),
      HourlyForecast(time: '06:00', icon: 'assets/icons/sunny.png', temperature: '19°'),
      HourlyForecast(time: '07:00', icon: 'assets/icons/cloudy.png', temperature: '21°'),
      HourlyForecast(time: '08:00', icon: 'assets/icons/partly_cloudy.png', temperature: '18°'),
      HourlyForecast(time: '09:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '10:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '11:00', icon: 'assets/icons/cloudy.png', temperature: '21°'),
      HourlyForecast(time: '12:00', icon: 'assets/icons/partly_cloudy.png', temperature: '18°'),
      HourlyForecast(time: '13:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '14:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '15:00', icon: 'assets/icons/cloudy.png', temperature: '21°'),
      HourlyForecast(time: '16:00', icon: 'assets/icons/partly_cloudy.png', temperature: '18°'),
      HourlyForecast(time: '17:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '18:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '19:00', icon: 'assets/icons/cloudy.png', temperature: '21°'),
      HourlyForecast(time: '20:00', icon: 'assets/icons/partly_cloudy.png', temperature: '18°'),
      HourlyForecast(time: '21:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '22:00', icon: 'assets/icons/sunny.png', temperature: '22°'),
      HourlyForecast(time: '23:00', icon: 'assets/icons/cloudy.png', temperature: '21°'),
      HourlyForecast(time: '00:00', icon: 'assets/icons/partly_cloudy.png', temperature: '18°')
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _weatherData.location,
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: const Icon(Icons.location_on, color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildWeatherCard(),
            const SizedBox(height: 30),
            Text('Today', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildHourlyForecast(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- UI BUILDER WIDGETS ---

  Widget _buildWeatherCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(25.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple.shade300.withOpacity(0.7), Colors.blue.shade300.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_weatherData.date, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: -30,
                        left: -20,
                        child: Image.asset(
                          _weatherData.weatherIcon,
                          width: 120,
                          errorBuilder: (context, error, stackTrace) => const SizedBox(width: 120), // Prevents error UI
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _weatherData.temperature,
                            style: GoogleFonts.poppins(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text('°', style: GoogleFonts.poppins(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white70)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      _weatherData.description,
                      style: GoogleFonts.poppins(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Divider(color: Colors.white30, thickness: 1),
              const SizedBox(height: 10),
              _buildWeatherDetails(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherDetails() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _detailItem(Icons.grain, 'Precipitation', _weatherData.precipitation),
        _detailItem(Icons.water_drop_outlined, 'Humidity', _weatherData.humidity),
        _detailItem(Icons.air, 'Wind', _weatherData.windSpeed),
      ],
    );
  }

  Widget _detailItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 2),
        Text(value, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildHourlyForecast() {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _hourlyForecasts.length,
        itemBuilder: (context, index) {
          final forecast = _hourlyForecasts[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedHourIndex = index;
              });
            },
            child: _buildHourlyCard(forecast, index == _selectedHourIndex),
          );
        },
      ),
    );
  }

  Widget _buildHourlyCard(HourlyForecast forecast, bool isSelected) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.deepPurple.shade300 : Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(forecast.time, style: GoogleFonts.poppins(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          Image.asset(
            forecast.icon,
            width: 40,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.cloud_off, size: 30); // Placeholder icon on error
            },
          ),
          const SizedBox(height: 10),
          Text(forecast.temperature, style: GoogleFonts.poppins(fontSize: 18, color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
