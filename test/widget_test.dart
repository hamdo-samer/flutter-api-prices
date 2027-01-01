import 'package:api_prices/main.dart';
import 'package:api_prices/network/dio_helper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('rejects paths outside the two supported quotes', () async {
    await expectLater(DioHelper.getData('other'), throwsArgumentError);
  });

  testWidgets('missing feed has a visible offline state', (tester) async {
    DioHelper.dio = null;
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('null'), findsNothing);
    expect(find.textContaining('METALS_API_BASE'), findsOneWidget);
  }, skip: DioHelper.configured);
}
