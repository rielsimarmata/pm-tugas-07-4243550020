import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../state/tugas_model.dart';

/// Menyediakan formulir untuk menambahkan tugas baru.
class HalamanTambah extends StatefulWidget {
  /// Membuat halaman formulir tugas.
  const HalamanTambah({super.key});

  /// Membuat state formulir dan tenggat sementara.
  @override
  State<HalamanTambah> createState() => _HalamanTambahState();
}

/// Mengelola input formulir dan tanggal tenggat secara lokal.
class _HalamanTambahState extends State<HalamanTambah> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;
  late final TextEditingController _mataKuliahController;
  DateTime? _tenggat;
  String? _errorTenggat;

  @override
  /// Menyiapkan controller saat state formulir dibuat.
  void initState() {
    super.initState();
    _judulController = TextEditingController();
    _mataKuliahController = TextEditingController();
  }

  @override
  /// Melepas controller saat state formulir tidak lagi digunakan.
  void dispose() {
    _judulController.dispose();
    _mataKuliahController.dispose();
    super.dispose();
  }

  /// Memilih tanggal tenggat dan memperbarui state jika masih terpasang.
  Future<void> _pilihTenggat() async {
    final sekarang = DateTime.now();
    final tanggal = await showDatePicker(
      context: context,
      initialDate: _tenggat ?? sekarang,
      firstDate: DateTime(sekarang.year - 1),
      lastDate: DateTime(sekarang.year + 10),
    );
    if (!mounted) return;
    if (tanggal != null) {
      setState(() {
        _tenggat = tanggal;
        _errorTenggat = null;
      });
    }
  }

  /// Memvalidasi formulir, menambah tugas, lalu kembali ke halaman sebelumnya.
  void _simpan() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;
    if (_tenggat == null) {
      setState(() => _errorTenggat = 'Tenggat harus dipilih');
      return;
    }

    context.read<TugasModel>().tambah(
          judul: _judulController.text.trim(),
          mataKuliah: _mataKuliahController.text.trim(),
          tenggat: _tenggat!,
        );
    context.pop();
  }

  @override
  /// Menampilkan kolom formulir dan pemilih tanggal.
  Widget build(BuildContext context) {
    final formatTanggal = DateFormat('d MMM yyyy');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul tugas',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Judul tidak boleh kosong'
                      : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _mataKuliahController,
              decoration: const InputDecoration(
                labelText: 'Mata kuliah',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Mata kuliah tidak boleh kosong'
                      : null,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pilihTenggat,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                _tenggat == null
                    ? 'Pilih tenggat'
                    : formatTanggal.format(_tenggat!),
              ),
            ),
            if (_errorTenggat != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorTenggat!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _simpan,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}

