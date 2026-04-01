import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/onboarding/selectable_card.dart';
import '../widgets/onboarding/gradient_button.dart';
import '../widgets/onboarding/progress_bar.dart';

class FrequencySelectionScreen extends StatefulWidget {
  const FrequencySelectionScreen({super.key});

  @override
  State<FrequencySelectionScreen> createState() => _FrequencySelectionScreenState();
}

class _FrequencySelectionScreenState extends State<FrequencySelectionScreen> {
  int? _selectedIndex;

  final List<Map<String, dynamic>> _frequencies = [
    {
      'title': 'Beginner',
      'subtitle': '0–2 days per week',
      'icon': Icons.bolt_outlined,
    },
    {
      'title': 'Consistent',
      'subtitle': '3–4 days per week',
      'icon': Icons.fitness_center_rounded,
    },
    {
      'title': 'Dedicated',
      'subtitle': '5–6 days per week',
      'icon': Icons.whatshot_rounded,
    },
    {
      'title': 'Elite',
      'subtitle': 'Daily training',
      'icon': Icons.star_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: OnboardingProgressBar(
          currentStep: 5,
          totalSteps: 5,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                "How often do you visit\nFuture Times Gym?",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Choose your weekly frequency to optimize your plan.",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white38,
                ),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _frequencies.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = _frequencies[index];
                    return SelectableCard(
                      title: item['title'],
                      subtitle: item['subtitle'],
                      icon: item['icon'],
                      isSelected: _selectedIndex == index,
                      onTap: () => setState(() => _selectedIndex = index),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  children: [
                    // Previous Button - Independent operation
                    SizedBox(
                      width: 56,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          context.pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.08),
                          foregroundColor: Colors.white.withValues(alpha: 0.7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.1),
                            width: 1,
                          ),
                        ),
                        child: const Icon(Icons.arrow_back_ios_rounded, size: 20),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Finish Button
                    Expanded(
                      child: SizedBox(
                        height: 64,
                        child: ElevatedButton(
                          onPressed: _selectedIndex != null ? () => context.go('/auth') : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFDABD13),
                            foregroundColor: Colors.black,
                            disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
                            disabledForegroundColor: Colors.white.withValues(alpha: 0.2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            "FINISH",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
