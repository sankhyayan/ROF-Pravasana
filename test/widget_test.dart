import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:website/main.dart';
import 'package:website/sections/about_section/about_section.dart';
import 'package:website/sections/amenities_section/amenities_section.dart';
import 'package:website/sections/connectivity_section/connectivity_section.dart';
import 'package:website/sections/disclaimer_section/disclaimer_footer.dart';
import 'package:website/sections/faq_section/faqs_section.dart';
import 'package:website/sections/highlights_section/highlights_section.dart';
import 'package:website/sections/price_section/price_section.dart';
import 'package:website/sections/requestViewing_section/requestViewing_section.dart';
import 'package:website/sections/summary_section/summary_section.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PravasaApp());
    
    // Just pump a few times to initialize the widget tree
    await tester.pump(); // Initial build
    await tester.pump(const Duration(milliseconds: 100)); // One more frame
    
    // Verify that our app starts with the correct title
    expect(find.text('ROF Pravasa'), findsOneWidget);
  });

  testWidgets('Navigation works correctly', (WidgetTester tester) async {
  await tester.pumpWidget(const PravasaApp());
  
  // Pump a specific number of frames to handle initial animations
  for (int i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
    
    // Verify that all main sections are present
    expect(find.byType(AboutSection), findsOneWidget);
    expect(find.byType(SummarySection), findsOneWidget);
    expect(find.byType(ConnectivitySection), findsOneWidget);
    expect(find.byType(AmenitiesSection), findsOneWidget);
    expect(find.byType(HighlightsSection), findsOneWidget);
    expect(find.byType(PriceSection), findsOneWidget);
    expect(find.byType(FaqsSection), findsOneWidget);
    expect(find.byType(ContactSection), findsOneWidget);
    expect(find.byType(DisclaimerFooter), findsOneWidget);
  });

  // Simple test that just verifies the app builds
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const PravasaApp());
    await tester.pump(); // Just one pump to initialize
    
    expect(find.byType(Scaffold), findsOneWidget);
  });
}