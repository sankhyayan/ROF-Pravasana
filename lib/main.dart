import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'sections/navBar_section/nav_bar.dart';
import 'sections/hero_section/hero_section.dart';
import 'sections/about_section/about_section.dart';
import 'sections/summary_section/summary_section.dart';
import 'sections/connectivity_section/connectivity_section.dart';
import 'sections/amenities_section/amenities_section.dart';
import 'sections/highlights_section/highlights_section.dart';
import 'sections/price_section/price_section.dart';
import 'sections/faq_section/faqs_section.dart';
import 'sections/requestViewing_section/requestViewing_section.dart';
import 'sections/disclaimer_section/disclaimer_footer.dart';
import 'global_widgets/section_divider.dart'; // Import the new divider

void main() => runApp(const PravasaApp());

class PravasaApp extends StatelessWidget {
  const PravasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ROF Pravasa',
      theme: appTheme(),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scroll = ScrollController();

  final keys = <String, GlobalKey>{
    'Home': GlobalKey(),
    'About': GlobalKey(),
    'Summary': GlobalKey(),
    'Connectivity': GlobalKey(),
    'Amenities': GlobalKey(),
    'Highlights': GlobalKey(),
    'Pricing': GlobalKey(),
    'FAQs': GlobalKey(),
    'Contact': GlobalKey(),
    'Disclaimer': GlobalKey(),
  };

  void _jump(String name) {
    final ctx = keys[name]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!context.mounted) {
      return const SizedBox.shrink();
    }
    return Scaffold(
      body: Stack(
        children: [
          /// Scrollable body
          Positioned.fill(
            top: kToolbarHeight, // leave space for navbar
            child: SingleChildScrollView(
              controller: _scroll,
              child: Column(
                children: [
                  _anchor(keys['Home']!, const HeroSection()),
                  // Add white lines between specific sections

                  _anchor(keys['About']!, const AboutSection()),

                  _anchor(keys['Summary']!, const SummarySection()),
                  const SectionDivider(color: Colors.white),

                  _anchor(keys['Connectivity']!, const ConnectivitySection()),
                  const SectionDivider(color: Colors.white),

                  _anchor(keys['Amenities']!, const AmenitiesSection()),
                  
                  _anchor(keys['Highlights']!, const HighlightsSection()),
                  
                  _anchor(keys['Pricing']!, const PriceSection()),
                  
                  _anchor(keys['FAQs']!, const FaqsSection()),
                  
                  _anchor(keys['Contact']!, const ContactSection()),
                  
                  _anchor(keys['Disclaimer']!, const DisclaimerFooter()),
                ],
              ),
            ),
          ),

          /// Fixed Top Nav bar (always visible)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: kToolbarHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TopNav(onJump: _jump),
            ),
          ),
        ],
      ),
    );
  }

  Widget _anchor(GlobalKey key, Widget child) =>
      KeyedSubtree(key: key, child: child);
}