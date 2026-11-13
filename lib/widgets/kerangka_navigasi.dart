import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../state/tugas_model.dart';

/// Menyediakan navigasi utama dan badge jumlah tugas aktif.
class KerangkaNavigasi extends StatelessWidget {
  /// Membuat kerangka dari cabang navigasi aktif.
  const KerangkaNavigasi({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  /// Menampilkan cabang navigasi, destinasi, dan tombol tambah.
  @override
  Widget build(BuildContext context) {
    final jumlah = context.select((TugasModel model) => model.jumlahAktif);

    return Scaffold(
      body: navigationShell,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tambah'),
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: [
          NavigationDestination(
            icon: Badge.count(
              count: jumlah,
              isLabelVisible: jumlah > 0,
              child: const Icon(Icons.task_alt),
            ),
            label: 'Tugas',
          ),
          const NavigationDestination(
            icon: Icon(Icons.insights),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}

