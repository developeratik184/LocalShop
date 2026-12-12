import 'package:flutter_test/flutter_test.dart';
import 'package:localshop/main.dart';

void main() {
  testWidgets('LocalShop home screen loads', (tester) async {
    await tester.pumpWidget(const LocalShopApp());
    expect(find.text('LocalShop'), findsOneWidget);
    expect(find.text('জনপ্রিয় দোকান'), findsOneWidget);
  });
}
