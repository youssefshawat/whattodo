
import 'package:flutter/material.dart';
import 'package:whattodo/pages/about/about_us.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group("About Screen", () {
    testWidgets('Profile Details', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AboutUsScreen(),
        ),
      );
      expect(find.text("About"), findsOneWidget);
      expect(find.text("Report an Issue"), findsOneWidget);
      expect(find.text("Having an issue ? Report it here"), findsOneWidget);
      expect(find.text("Youssef Shawat"), findsOneWidget);
      expect(find.text("youssefshawat"), findsOneWidget);
      expect(find.text("youssefshawat0@gmail.com"), findsOneWidget);
      expect(find.text("1.0.0"), findsOneWidget);
    });
  });
}
