import 'package:flutter_test/flutter_test.dart';
import 'package:small_shop_order_manager/main.dart';

void main() {
  testWidgets('Small Shop Order Manager app loads with its title', (tester) async {
    await tester.pumpWidget(const SmallShopOrderManagerApp());
    expect(find.text('Small Shop Order Manager'), findsWidgets);
  });
}
