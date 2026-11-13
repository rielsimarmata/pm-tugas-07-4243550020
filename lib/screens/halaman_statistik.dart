import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/tugas_model.dart';

class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});

  @override
  Widget build(BuildContext context) {
    final tugas = context.watch<TugasModel>();
    final persentase = tugas.persentaseSelesai;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _barisStatistik('Total tugas', tugas.total),
          _barisStatistik('Tugas selesai', tugas.jumlahSelesai),
          _barisStatistik('Tugas aktif', tugas.jumlahAktif),
          const SizedBox(height: 24),
          Text(
            'Persentase selesai: ${persentase.toStringAsFixed(1)}%',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: persentase / 100),
        ],
      ),
    );
  }

  Widget _barisStatistik(String label, int nilai) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      trailing: Text('$nilai'),
    );
  }
}
