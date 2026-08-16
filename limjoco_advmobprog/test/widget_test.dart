import 'package:flutter_test/flutter_test.dart';
import 'package:limjoco_advmobprog/main.dart';

void main() {
  testWidgets('E-Commerce App loads successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const RoblesAdvMobProg(),
    );

    await tester.pump();

    expect(
      find.byType(RoblesAdvMobProg),
      findsOneWidget,
    );
  });
}