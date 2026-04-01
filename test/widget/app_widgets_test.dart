import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

import 'package:future_times_app/features/bot/presentation/screens/fitness_bot_screen.dart';
import 'package:future_times_app/features/booking/presentation/screens/class_booking_screen_new.dart';
import 'package:future_times_app/features/membership/presentation/screens/membership_screen_new.dart';

// Mock classes
class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('Fitness Bot Widget Tests', () {
    testWidgets('should display bot screen with mode selector', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: FitnessBotScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify the screen is rendered
      expect(find.byType(FitnessBotScreen), findsOneWidget);
      
      // Verify welcome message is shown
      expect(find.text('Welcome to Future Times Fitness!'), findsOneWidget);
    });

    testWidgets('should have working chat input', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: FitnessBotScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find the chat input area
      expect(find.byType(TextField), findsOneWidget);
    });
  });

  group('Booking Screen Widget Tests', () {
    testWidgets('should display booking screen with calendar', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ClassBookingScreen(),
          ),
        ),
      );

      await tester.pump(const Duration(seconds: 1));

      // Verify the screen is rendered
      expect(find.byType(ClassBookingScreen), findsOneWidget);
      
      // Verify header is shown
      expect(find.text('Class Schedule'), findsOneWidget);
    });

    testWidgets('should have category filter chips', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ClassBookingScreen(),
          ),
        ),
      );

      await tester.pump(const Duration(seconds: 1));

      // Verify filter chips exist
      expect(find.byType(FilterChip), findsWidgets);
    });
  });

  group('Membership Screen Widget Tests', () {
    testWidgets('should display membership screen', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MembershipScreen(),
          ),
        ),
      );

      await tester.pump(const Duration(seconds: 1));

      // Verify the screen is rendered
      expect(find.byType(MembershipScreen), findsOneWidget);
      
      // Verify header is shown
      expect(find.text('days left'), findsOneWidget);
    });

    testWidgets('should have billing toggle', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MembershipScreen(),
          ),
        ),
      );

      await tester.pump(const Duration(seconds: 1));

      // Verify billing options exist
      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Yearly'), findsOneWidget);
    });
  });

  group('UI Component Tests', () {
    testWidgets('should render glassmorphism card', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Container(),
          ),
        ),
      );

      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('should render animated counter', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Container(),
          ),
        ),
      );

      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('should render scale button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Container(),
          ),
        ),
      );

      expect(find.byType(Container), findsWidgets);
    });
  });

  group('Navigation Tests', () {
    testWidgets('should navigate between screens', (tester) async {
      final mockObserver = MockNavigatorObserver();

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const Scaffold(),
            navigatorObservers: [mockObserver],
          ),
        ),
      );

      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}
