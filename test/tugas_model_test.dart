import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4243550020/state/tugas_model.dart';

void main() {
  group('TugasModel', () {
    final tenggat = DateTime(2026, 12, 1);

    test('tambah menambah item dan memanggil listener tepat sekali', () {
      final model = TugasModel();
      var jumlahNotifikasi = 0;
      model.addListener(() => jumlahNotifikasi++);

      model.tambah(
        judul: 'Laporan',
        mataKuliah: 'Pemrograman',
        tenggat: tenggat,
      );

      expect(model.daftar, hasLength(1));
      expect(model.daftar.single.judul, 'Laporan');
      expect(jumlahNotifikasi, 1);
      model.dispose();
    });

    test('tandaiSelesai memperbarui status dan jumlah tugas', () {
      final model = TugasModel();
      model.tambah(
        judul: 'Laporan',
        mataKuliah: 'Pemrograman',
        tenggat: tenggat,
      );
      final id = model.daftar.single.id;

      model.tandaiSelesai(id);

      expect(model.daftar.single.selesai, isTrue);
      expect(model.jumlahSelesai, 1);
      expect(model.jumlahAktif, 0);
      model.dispose();
    });

    test('hapus menghilangkan item dan ID tidak dikenal tanpa notifikasi', () {
      final model = TugasModel();
      var jumlahNotifikasi = 0;
      model.addListener(() => jumlahNotifikasi++);
      model.tambah(
        judul: 'Laporan',
        mataKuliah: 'Pemrograman',
        tenggat: tenggat,
      );
      final id = model.daftar.single.id;
      expect(jumlahNotifikasi, 1);

      model.hapus('id-tidak-dikenal');
      expect(jumlahNotifikasi, 1);
      expect(model.daftar, hasLength(1));

      model.hapus(id);
      expect(model.daftar, isEmpty);
      expect(jumlahNotifikasi, 2);
      model.dispose();
    });

    test('persentase selesai nol saat kosong dan benar untuk sebagian tugas', () {
      final model = TugasModel();
      expect(model.persentaseSelesai, 0.0);

      model.tambah(
        judul: 'Laporan 1',
        mataKuliah: 'Pemrograman',
        tenggat: tenggat,
      );
      model.tambah(
        judul: 'Laporan 2',
        mataKuliah: 'Basis Data',
        tenggat: tenggat,
      );
      model.tandaiSelesai(model.daftar.first.id);

      expect(model.persentaseSelesai, 50.0);
      model.dispose();
    });
  });
}
