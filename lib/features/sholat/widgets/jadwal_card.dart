import 'package:flutter/material.dart';

class JadwalCard extends StatelessWidget {
  final String title;
  final String time;

  const JadwalCard({
    super.key,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.access_time, color: Colors.teal.shade700),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Text(
          time,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
