import 'package:flutter/foundation.dart';

import '../models/tugas_kuliah.dart';

/// Mengelola daftar tugas dan memberi tahu perubahan kepada pendengar.
class TugasModel extends ChangeNotifier {
  final List<TugasKuliah> _daftar = [];
  int _idCounter = 0;

  /// Mengembalikan daftar yang tidak dapat dimutasi oleh pemanggil.
  List<TugasKuliah> get daftar => List.unmodifiable(_daftar);

  /// Mengembalikan jumlah seluruh tugas.
  int get total => _daftar.length;

  /// Mengembalikan jumlah tugas yang selesai.
  int get jumlahSelesai => _daftar.where((tugas) => tugas.selesai).length;

  /// Mengembalikan jumlah tugas yang masih aktif.
  int get jumlahAktif => total - jumlahSelesai;

  /// Mengembalikan persentase tugas yang selesai, atau nol jika kosong.
  double get persentaseSelesai =>
      total == 0 ? 0.0 : jumlahSelesai / total * 100;

  /// Menambahkan tugas baru dengan ID unik lalu memberi tahu pendengar.
  void tambah({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    final id = '${DateTime.now().microsecondsSinceEpoch}-${_idCounter++}';
    _daftar.add(
      TugasKuliah(
        id: id,
        judul: judul,
        mataKuliah: mataKuliah,
        tenggat: tenggat,
      ),
    );
    notifyListeners();
  }

  /// Membalik status tugas dan memberi tahu pendengar jika tugas ditemukan.
  void tandaiSelesai(String id) {
    final index = _daftar.indexWhere((tugas) => tugas.id == id);
    if (index == -1) return;

    _daftar[index] = _daftar[index].copyWith(
      selesai: !_daftar[index].selesai,
    );
    notifyListeners();
  }

  /// Menghapus tugas dan memberi tahu pendengar jika tugas ditemukan.
  void hapus(String id) {
    final index = _daftar.indexWhere((tugas) => tugas.id == id);
    if (index == -1) return;

    _daftar.removeAt(index);
    notifyListeners();
  }
}
