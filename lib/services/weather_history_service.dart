class WeatherHistoryService {
  static final WeatherHistoryService _instance =
      WeatherHistoryService._internal();

  factory WeatherHistoryService() => _instance;

  WeatherHistoryService._internal();

  final List<Map<String, dynamic>> _history = [];

  List<Map<String, dynamic>> getHistory() {
    return _history.reversed.toList(); // Biar terbaru di atas
  }

  void addHistory(String city, double temp, String condition) {
    _history.add({
      "city": city,
      "temp": temp,
      "condition": condition,
      "time": DateTime.now(),
    });
  }
}
