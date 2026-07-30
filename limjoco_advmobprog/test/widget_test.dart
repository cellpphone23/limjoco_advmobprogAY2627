import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:limjoco_advmobprog/main.dart';

void main() {
  testWidgets('Theme switch is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ThemeModel(),
        child: const MyApp(),
      ),
    );

    expect(find.text('App State Example'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);
    expect(
      find.text('Toggle the theme using the switch in the app bar.'),
      findsOneWidget,
    );
  });
}