import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_weather_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Weather App Integration Tests', () {
    testWidgets('App launches and shows home screen', (WidgetTester tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle();

      // Verify that the app title is displayed
      expect(find.text('Weather App'), findsOneWidget);
    });

    testWidgets('Search functionality works', (WidgetTester tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle();

      // Find the search field and enter a city name
      final searchField = find.byType(TextField);
      expect(searchField, findsOneWidget);

      await tester.enterText(searchField, 'Madrid');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      // The app should attempt to load weather data for Madrid
      // Note: This test might show loading indicators or error messages
      // depending on network connectivity and API availability
    });

    testWidgets('Settings dialog can be opened', (WidgetTester tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle();

      // Find and tap the menu button
      final menuButton = find.byIcon(Icons.more_vert);
      expect(menuButton, findsOneWidget);
      
      await tester.tap(menuButton);
      await tester.pumpAndSettle();

      // Find and tap the settings option
      final settingsOption = find.text('Settings');
      expect(settingsOption, findsOneWidget);
      
      await tester.tap(settingsOption);
      await tester.pumpAndSettle();

      // Verify settings dialog is shown
      expect(find.text('Settings'), findsWidgets);
    });

    testWidgets('Pull to refresh works', (WidgetTester tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle();

      // Find the RefreshIndicator and trigger pull-to-refresh
      final refreshIndicator = find.byType(RefreshIndicator);
      expect(refreshIndicator, findsOneWidget);

      await tester.fling(refreshIndicator, const Offset(0, 300), 1000);
      await tester.pump();
      
      // Wait for refresh animation
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // The app should attempt to refresh weather data
    });
  });
}
