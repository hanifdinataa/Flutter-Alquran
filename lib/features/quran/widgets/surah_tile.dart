import 'package:flutter/material.dart';
import '../../../data/models/surah_model.dart';
import '../screens/surah_detail_screen.dart';

class SurahTile extends StatelessWidget {
  final SurahModel surah;

  const SurahTile({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CircleAvatar(
          child: Text('${surah.number}'),
        ),
        title: Text(
          surah.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('(${surah.translation}) • ${surah.totalVerses} Ayat'),
        trailing: const Icon(Icons.arrow_forward_ios_rounded),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SurahDetailScreen(
                surahNumber: surah.number,
                surahName: surah.name,
              ),
            ),
          );
        },
      ),
    );
  }
}
