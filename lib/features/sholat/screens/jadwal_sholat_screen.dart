import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_styles.dart';
import '../../../features/sholat/widgets/jadwal_card.dart';
import '../providers/jadwal_provider.dart';

class JadwalSholatScreen extends StatelessWidget {
  const JadwalSholatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JadwalProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Sholat'),
        centerTitle: true,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.jadwal == null
              ? const Center(child: Text('Gagal memuat jadwal'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      'Wilayah: ${provider.jadwal!.lokasi}',
                      style: AppStyles.subTitle,
                    ),
                    const SizedBox(height: 12),
                    JadwalCard(title: 'Imsak', time: provider.jadwal!.imsak),
                    JadwalCard(title: 'Subuh', time: provider.jadwal!.subuh),
                    JadwalCard(title: 'Dzuhur', time: provider.jadwal!.dzuhur),
                    JadwalCard(title: 'Ashar', time: provider.jadwal!.ashar),
                    JadwalCard(title: 'Maghrib', time: provider.jadwal!.maghrib),
                    JadwalCard(title: 'Isya', time: provider.jadwal!.isya),
                  ],
                ),
    );
  }
}
