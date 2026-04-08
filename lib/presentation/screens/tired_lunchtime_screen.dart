import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class TiredLunchtimeScreen extends ConsumerStatefulWidget {
  const TiredLunchtimeScreen({super.key});

  @override
  ConsumerState<TiredLunchtimeScreen> createState() => _TiredLunchtimeScreenState();
}

class _TiredLunchtimeScreenState extends ConsumerState<TiredLunchtimeScreen> {
  String? _selectedAnswer;

  Widget _buildProgressTracker(int step, int total) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            value: step / total,
            strokeWidth: 3,
            backgroundColor: FTColors.navyBorder.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(FTColors.blue),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/plans-results');
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: FTColors.glassNavy(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.only(left: 6.0),
                        child: Icon(Icons.arrow_back_ios, color: FTColors.textPrimary, size: 20),
                      ),
                    ),
                  ),
                  _buildProgressTracker(21, 21),
                ],
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Do you usually feel tired\naround lunchtime?',
                style: GoogleFonts.poppins(
                  color: FTColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Answer Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Yes Option
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedAnswer = 'yes';
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                      decoration: BoxDecoration(
                        color: _selectedAnswer == 'yes'
                            ? FTColors.blue.withOpacity(0.15)
                            : FTColors.glassNavy(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _selectedAnswer == 'yes'
                              ? FTColors.blue
                              : FTColors.navyBorder,
                          width: _selectedAnswer == 'yes' ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Yes',
                            style: GoogleFonts.poppins(
                              color: FTColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (_selectedAnswer == 'yes')
                            Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: FTColors.yellow,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, color: FTColors.navy, size: 16),
                            ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // No Option
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedAnswer = 'no';
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                      decoration: BoxDecoration(
                        color: _selectedAnswer == 'no'
                            ? FTColors.blue.withOpacity(0.15)
                            : FTColors.glassNavy(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _selectedAnswer == 'no'
                              ? FTColors.blue
                              : FTColors.navyBorder,
                          width: _selectedAnswer == 'no' ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'No',
                            style: GoogleFonts.poppins(
                              color: FTColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (_selectedAnswer == 'no')
                            Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: FTColors.yellow,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, color: FTColors.navy, size: 16),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Continue Button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  gradient: FTColors.blueGradient,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _selectedAnswer != null ? () {
                    ref.read(onboardingProvider.notifier).setTiredAtLunchtime(
                      _selectedAnswer == 'yes',
                    );
                    // Onboarding complete -> Theme selection -> Loading -> Plan ready -> Signup -> Home
                    context.go('/theme-selection');
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    disabledBackgroundColor: FTColors.glassNavy(0.3),
                  ),
                  child: Text(
                    'Complete Onboarding',
                    style: GoogleFonts.poppins(
                      color: _selectedAnswer != null ? Colors.white : FTColors.textSecondary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
