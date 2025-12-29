import 'package:flutter/material.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/surah_model.dart';
import '../widgets/surah_tile.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({Key? key}) : super(key: key);

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  late Future<List<SurahModel>> _surahList;

  @override
  void initState() {
    super.initState();
    _surahList = ApiService.fetchSurahList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Surah'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<SurahModel>>(
        future: _surahList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          }

          final surahList = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: surahList.length,
            itemBuilder: (context, index) {
              return SurahTile(surah: surahList[index]);
            },
          );
        },
      ),
    );
  }
}
