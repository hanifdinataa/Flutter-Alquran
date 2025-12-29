import 'package:flutter/material.dart';
import '../../../data/models/ayat_model.dart';
import '../../../data/services/api_service.dart';
import '../widgets/ayat_tile.dart';

class SurahDetailScreen extends StatefulWidget {
  final int surahNumber;
  final String surahName;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  late Future<List<AyatModel>> _ayatList;

  @override
  void initState() {
    super.initState();
    _ayatList = ApiService.fetchAyatBySurah(widget.surahNumber);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surahName),
        centerTitle: true,
      ),
      body: FutureBuilder<List<AyatModel>>(
        future: _ayatList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final ayats = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: ayats.length,
            itemBuilder: (context, index) {
              return AyatTile(ayat: ayats[index]);
            },
          );
        },
      ),
    );
  }
}
