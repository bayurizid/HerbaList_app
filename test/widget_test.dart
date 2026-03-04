import 'package:flutter_test/flutter_test.dart';
import 'package:herbalistapp/main.dart';

void main() {
  testWidgets('HerbaList loads correctly', (WidgetTester tester) async {

    await tester.pumpWidget(const HerbaListApp());

    // Pastikan judul utama tampil
    expect(find.text('HerbaList'), findsOneWidget);

    // Pastikan teks halaman awal muncul
    expect(find.text('Pilih Keluhan Anda'), findsOneWidget);
  });
}