import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather UI',
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 246, 249),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                "Malang",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Text(
                "25°",
                style: TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  WeatherItem(
                    day: "Minggu",
                    icon: Icons.wb_sunny,
                    temp: "20°C",
                    color: Colors.amber, // warna kuning
                  ),
                  WeatherItem(
                    day: "Senin",
                    icon: Icons.cloudy_snowing,
                    temp: "23°C",
                    color: Colors.blue, // warna biru
                  ),
                  WeatherItem(
                    day: "Selasa",
                    icon: Icons.cloud,
                    temp: "22°C",
                    color: Colors.grey, // warna abu-abu
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;
  final Color color; // tambah warna

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
    this.color = Colors.black, // default warna hitam
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(day),
        const SizedBox(height: 5),
        Icon(
          icon,
          size: 40,
          color: color, // pakai warna
        ),
        const SizedBox(height: 5),
        Text(temp),
      ],
    );
  }
}
