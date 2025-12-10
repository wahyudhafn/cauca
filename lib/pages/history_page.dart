import 'package:flutter/material.dart';
import '../data/history_data.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Pencarian"),
        backgroundColor: Colors.blueAccent,
      ),
      body: weatherHistory.isEmpty
          ? const Center(
              child: Text(
                "Belum ada riwayat",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: weatherHistory.length,
              itemBuilder: (context, index) {
                final item = weatherHistory[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.location_city,
                      color: Colors.blueAccent,
                    ),
                    title: Text(item["city"]),
                    subtitle: Text(
                        "${item["condition"]} — ${item["temp"]}°C\n${item["time"]}"),
                  ),
                );
              },
            ),
    );
  }
}
