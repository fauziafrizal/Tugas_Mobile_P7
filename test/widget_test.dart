import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tugas_7/main.dart';
import 'package:tugas_7/models/cart.dart';   // ← PENTING: ini harus benar

void main() {
  testWidgets('Menampilkan halaman Daftar Skincare',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartModel(), // ← tidak merah jika import benar
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Daftar Skincare'), findsOneWidget);
  });
}
