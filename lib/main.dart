import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'router/app_router.dart';
import 'state/tugas_model.dart';

/// Menjalankan aplikasi dengan state tugas yang tersedia di seluruh halaman.
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TugasModel(),
      child: const PlannerApp(),
    ),
  );
}

/// Mengatur tema aplikasi dan router utama.
class PlannerApp extends StatelessWidget {
  /// Membuat aplikasi planner.
  const PlannerApp({super.key});

  /// Membuat konfigurasi Material 3 dan memasang router.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      routerConfig: appRouter,
    );
  }
}

