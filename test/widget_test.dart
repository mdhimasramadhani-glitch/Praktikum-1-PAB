// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Pastikan import ini sesuai dengan nama project Anda
import 'package:praktikum_buku_prak1/main.dart';

void main() {
  testWidgets('Perpustakaan UI smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Menggunakan PerpustakaanApp sesuai nama class di main.dart
    await tester.pumpWidget(const PerpustakaanApp());

    // Cek apakah ada teks 'Ruang Baca Digital:' di halaman awal
    expect(find.text('Ruang Baca Digital:'), findsOneWidget);
    
    // Cek apakah ada tombol kategori 'Fiksi & Novel'
    expect(find.text('Fiksi & Novel'), findsOneWidget);

    // Cek bahwa angka '0' dari aplikasi counter bawaan sudah tidak ada
    expect(find.text('0'), findsNothing);
  });
}
