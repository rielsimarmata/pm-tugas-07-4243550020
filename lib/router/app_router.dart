import 'package:go_router/go_router.dart';

import '../screens/halaman_daftar.dart';
import '../screens/halaman_statistik.dart';
import '../screens/halaman_tambah.dart';
import '../widgets/kerangka_navigasi.dart';

/// Mengatur navigasi shell dan halaman tambah tugas.
final GoRouter appRouter = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          KerangkaNavigasi(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HalamanDaftar(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const HalamanStatistik(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/tambah',
      builder: (context, state) => const HalamanTambah(),
    ),
  ],
);
