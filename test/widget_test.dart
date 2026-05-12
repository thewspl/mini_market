import 'package:flutter_test/flutter_test.dart';
import 'package:mini_market/main.dart';

void main() {
  testWidgets('App launches correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniMarketApp());

    // Login sayfasının yüklendiğini doğrula
    expect(find.text('Mini Market'), findsOneWidget);
    expect(find.text('Giriş Yap'), findsOneWidget);
  });
}
