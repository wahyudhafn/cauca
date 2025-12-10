import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../data/history_data.dart';

class WeatherAPIPage extends StatefulWidget {
  @override
  State<WeatherAPIPage> createState() => _WeatherAPIPageState();
}

class _WeatherAPIPageState extends State<WeatherAPIPage> {
  TextEditingController cityController = TextEditingController();

  String apiKey = "5ec969fe6a194fb2b0734907251012";
  Map<String, dynamic>? weatherData;

  Future<void> getWeather(String city) async {
    if (city.isEmpty) return;

    final url = Uri.parse(
      "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$city&days=7&aqi=no&alerts=no",
    );

    try {
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["location"] != null) {
        setState(() => weatherData = data);

        // --- SIMPAN HISTORY ---
        weatherHistory.add({
          "city": data["location"]["name"],
          "temp": data["current"]["temp_c"],
          "condition": data["current"]["condition"]["text"],
          "time": DateTime.now().toString().substring(0, 16),
        });

      } else {
        setState(() => weatherData = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Kota tidak ditemukan!")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal mengambil data!")),
      );
    }
  }

  IconData _getWeatherIcon(String text) {
    text = text.toLowerCase();
    if (text.contains("sun") || text.contains("clear")) return Icons.wb_sunny;
    if (text.contains("cloud")) return Icons.cloud;
    if (text.contains("rain")) return Icons.umbrella;
    if (text.contains("snow")) return Icons.ac_unit;
    if (text.contains("storm")) return Icons.bolt;
    return Icons.help_outline;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cek Cuaca + 7 Hari"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: cityController,
                decoration: InputDecoration(
                  labelText: "Masukkan nama kota",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  getWeather(cityController.text.trim());
                },
                child: Text("Cek Cuaca"),
              ),

              const SizedBox(height: 25),

              if (weatherData != null)
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          weatherData!["location"]["name"],
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Icon(
                          _getWeatherIcon(
                              weatherData!["current"]["condition"]["text"]),
                          size: 70,
                          color: Colors.orange,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "${weatherData!["current"]["temp_c"]}°C",
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          weatherData!["current"]["condition"]["text"],
                          style: TextStyle(
                              fontSize: 20, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              if (weatherData != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Prakiraan Cuaca 7 Hari",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    ...weatherData!["forecast"]["forecastday"]
                        .map<Widget>((day) {
                      String date = day["date"];
                      String cond = day["day"]["condition"]["text"];
                      double max = day["day"]["maxtemp_c"];
                      double min = day["day"]["mintemp_c"];

                      return Card(
                        child: ListTile(
                          leading: Icon(
                            _getWeatherIcon(cond),
                            size: 35,
                            color: Colors.blueAccent,
                          ),
                          title: Text(date),
                          subtitle: Text(cond),
                          trailing: Text(
                            "${max.toStringAsFixed(1)}° / ${min.toStringAsFixed(1)}°",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
