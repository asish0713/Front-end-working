import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

void main() {
  group('TypographyText Widget Tests', () {
    testWidgets('should render heading1 text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.heading1('Test Heading 1'),
          ),
        ),
      );

      expect(find.text('Test Heading 1'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render heading2 text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.heading2('Test Heading 2'),
          ),
        ),
      );

      expect(find.text('Test Heading 2'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render bodyMedium text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.bodyMedium('Test Body Text'),
          ),
        ),
      );

      expect(find.text('Test Body Text'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render buttonText correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.buttonText('Test Button'),
          ),
        ),
      );

      expect(find.text('Test Button'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render linkText with onTap correctly', (WidgetTester tester) async {
      bool tapped = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.linkText(
              'Test Link',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Test Link'), findsOneWidget);
      expect(find.byType(GestureDetector), findsOneWidget);
      
      await tester.tap(find.text('Test Link'));
      expect(tapped, isTrue);
    });

    testWidgets('should render placeholderText correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.placeholderText('Test Placeholder'),
          ),
        ),
      );

      expect(find.text('Test Placeholder'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render caption text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.caption('Test Caption'),
          ),
        ),
      );

      expect(find.text('Test Caption'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render subtitle text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.subtitle('Test Subtitle'),
          ),
        ),
      );

      expect(find.text('Test Subtitle'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render bodyLarge text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.bodyLarge('Test Body Large'),
          ),
        ),
      );

      expect(find.text('Test Body Large'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render bodySmall text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.bodySmall('Test Body Small'),
          ),
        ),
      );

      expect(find.text('Test Body Small'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should render heading3 text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.heading3('Test Heading 3'),
          ),
        ),
      );

      expect(find.text('Test Heading 3'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should handle custom color correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.heading1(
              'Test Heading',
              color: Colors.red,
            ),
          ),
        ),
      );

      expect(find.text('Test Heading'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should handle text alignment correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.heading1(
              'Test Heading',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );

      expect(find.text('Test Heading'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('should handle maxLines correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TypographyText.bodyMedium(
              'Test Body Text',
              maxLines: 2,
            ),
          ),
        ),
      );

      expect(find.text('Test Body Text'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });
  });
}
