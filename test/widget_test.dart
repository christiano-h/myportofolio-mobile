import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  // Menguji bahwa beranda tampil dan Tambah Proyek mengarahkan ke LoginScreen saat belum login
  testWidgets(
    'Home renders and Tambah Proyek redirects to Login when logged out',
    (tester) async {
      await tester.pumpWidget(MyApp(apiClient: ApiClient()));
      expect(find.text('MyPortfolio'), findsOneWidget);
      expect(find.text('Lihat Pengalaman'), findsOneWidget);

      await tester.tap(find.text('Tambah Proyek'));
      await tester.pumpAndSettle();

      expect(find.text('Login'), findsWidgets);
      expect(tester.takeException(), isNull);
    },
  );

  // Menguji bahwa Tambah Pengalaman juga dilindungi route guard saat belum login
  testWidgets('Tambah Pengalaman redirects to Login when logged out', (
    tester,
  ) async {
    await tester.pumpWidget(MyApp(apiClient: ApiClient()));

    await tester.ensureVisible(find.text('Tambah Pengalaman'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah Pengalaman'));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
