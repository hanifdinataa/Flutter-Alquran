import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:quranify/shared/widgets/custom_appbar.dart';
import 'package:quranify/shared/widgets/bottom_nav.dart';
import 'package:quranify/core/constants/app_colors.dart';
import 'package:quranify/core/constants/app_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Iconsax.book, 'title': 'Qur\'an', 'route': '/quran'},
      {'icon': Iconsax.clock, 'title': 'Jadwal Sholat', 'route': '/sholat'},
      {'icon': Iconsax.location, 'title': 'Qiblat', 'route': '/qiblah'},
      {'icon': Iconsax.clock_rotate_left, 'title': 'Riwayat', 'route': '/riwayat'},
    ];

    return Scaffold(
      appBar: const CustomAppBar(title: 'Assalamu’alaikum 👋'),
      bottomNavigationBar: const BottomNav(currentIndex: 0),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat datang di Quranify',
              style: AppStyles.headline1,
            ),
            const SizedBox(height: 10),
            Text(
              'Aplikasi Al-Quran, Jadwal Sholat & Qiblat',
              style: AppStyles.subText,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: menuItems.map((item) {
                  return InkWell(
                    onTap: () => Navigator.pushNamed(context, item['route']!),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 6,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item['icon'] as IconData, size: 40, color: AppColors.primary),
                          const SizedBox(height: 10),
                          Text(
                            item['title']!,
                            style: AppStyles.menuText,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
