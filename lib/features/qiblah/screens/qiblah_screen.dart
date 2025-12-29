import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:provider/provider.dart';
import '../providers/qiblah_provider.dart';

class QiblahScreen extends StatelessWidget {
  const QiblahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final qiblahProvider = Provider.of<QiblahProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arah Kiblat'),
        centerTitle: true,
      ),
      body: qiblahProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : StreamBuilder<QiblahDirection>(
              stream: FlutterQiblah.qiblahStream,
              builder: (_, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final qiblah = snapshot.data!;
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: (qiblah.qiblahDirection * (3.14 / 180) * -1),
                        child: Image.asset(
                          'assets/images/compass.png',
                          width: 200,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Arah Kiblat: ${qiblah.qiblahDirection.toStringAsFixed(2)}°',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
