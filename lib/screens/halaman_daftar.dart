import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/tugas_kuliah.dart';
import '../state/tugas_model.dart';

/// Pilihan filter lokal untuk daftar tugas.
enum FilterTugas { semua, aktif, selesai }

/// Menampilkan tugas dengan filter yang hanya berlaku pada halaman ini.
class HalamanDaftar extends StatefulWidget {
  /// Membuat halaman daftar tugas.
  const HalamanDaftar({super.key});

  /// Membuat state lokal untuk pilihan filter.
  @override
  State<HalamanDaftar> createState() => _HalamanDaftarState();
}

/// Menyimpan filter sementara dan menyusun tampilan daftar tugas.
class _HalamanDaftarState extends State<HalamanDaftar> {
  FilterTugas _filter = FilterTugas.semua;

  /// Menyaring dan mengurutkan tugas berdasarkan pilihan lokal.
  @override
  Widget build(BuildContext context) {
    final semuaTugas = context.watch<TugasModel>().daftar;
    final tugas = semuaTugas.where((item) {
      return switch (_filter) {
        FilterTugas.semua => true,
        FilterTugas.aktif => !item.selesai,
        FilterTugas.selesai => item.selesai,
      };
    }).toList()..sort((a, b) => a.tenggat.compareTo(b.tenggat));

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Wrap(
              spacing: 8,
              children: [
                _filterChip('Semua', FilterTugas.semua),
                _filterChip('Aktif', FilterTugas.aktif),
                _filterChip('Selesai', FilterTugas.selesai),
              ],
            ),
          ),
          Expanded(
            child: tugas.isEmpty
                ? const Center(child: Text('Belum ada tugas'))
                : ListView.builder(
                    itemCount: tugas.length,
                    itemBuilder: (context, index) =>
                        _itemTugas(context, tugas[index]),
                  ),
          ),
        ],
      ),
    );
  }

  /// Membuat chip untuk memilih filter daftar.
  FilterChip _filterChip(String label, FilterTugas filter) {
    return FilterChip(
      label: Text(label),
      selected: _filter == filter,
      onSelected: (_) => setState(() => _filter = filter),
    );
  }

  /// Membuat satu baris tugas beserta aksi selesai dan hapus.
  Widget _itemTugas(BuildContext context, TugasKuliah tugas) {
    final formatTanggal = DateFormat('d MMM yyyy');
    return ListTile(
      leading: Checkbox(
        value: tugas.selesai,
        onChanged: (_) =>
            context.read<TugasModel>().tandaiSelesai(tugas.id),
      ),
      title: Text(
        tugas.judul,
        style: TextStyle(
          decoration: tugas.selesai ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        '${tugas.mataKuliah} · ${formatTanggal.format(tugas.tenggat)}',
      ),
      trailing: IconButton(
        tooltip: 'Hapus tugas',
        icon: const Icon(Icons.delete_outline),
        onPressed: () => context.read<TugasModel>().hapus(tugas.id),
      ),
    );
  }
}

