import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:masjid_hub/main.dart';

void main() {
  testWidgets('MasjidHub app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MasjidHubApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
