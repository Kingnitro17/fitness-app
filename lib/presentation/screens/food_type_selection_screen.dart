import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class FoodTypeSelectionScreen extends ConsumerStatefulWidget {
  const FoodTypeSelectionScreen({super.key});

  @override
  ConsumerState<FoodTypeSelectionScreen> createState() => _FoodTypeSelectionScreenState();
}

class _FoodTypeSelectionScreenState extends ConsumerState<FoodTypeSelectionScreen> {
  final Set<String> _selectedTypes = {};

  final List<Map<String, dynamic>> _foodTypes = [
    {
      'title': 'Fast',
      'subtitle': 'Under 10 mins preparation',
      'icon': Icons.timer,
    },
    {
      'title': 'Easy',
      'subtitle': 'Five ingredients or less',
      'icon': Icons.sentiment_satisfied,
    },
    {
      'title': 'Inexpensive',
      'subtitle': 'Easier on your budget',
      'icon': Icons.attach_money,
    },
    {
      'title': 'To go',
      'subtitle': 'Container friendly',
      'icon': Icons.takeout_dining,
    },
    {
      'title': 'Foodie',
      'subtitle': 'Delicious and varied',
      'icon': Icons.restaurant,
    },
  ];

  void _toggleType(String type) {
    setState(() {
      if (_selectedTypes.contains(type)) {
        _selectedTypes.remove(type);
      } else {
        _selectedTypes.add(type);
      }
    });
  }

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
                        context.go('/nutrition-choices');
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
                  _buildProgressTracker(19, 21),
                ],
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'What kind of food do\nyou cook at home?',
                style: GoogleFonts.poppins(
                  color: FTColors.textPrimary,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Choose all that apply',
                style: GoogleFonts.inter(
                  color: FTColors.textSecondary,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Food Types List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _foodTypes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final type = _foodTypes[index];
                  final isSelected = _selectedTypes.contains(type['title']);

                  return GestureDetector(
                    onTap: () => _toggleType(type['title']),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                      decoration: BoxDecoration(
                        color: isSelected ? FTColors.blue.withOpacity(0.15) : FTColors.glassNavy(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? FTColors.blue : FTColors.navyBorder,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(type['icon'], color: isSelected ? FTColors.blue : FTColors.textSecondary, size: 28),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  type['title'],
                                  style: GoogleFonts.poppins(
                                    color: FTColors.textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  type['subtitle'],
                                  style: GoogleFonts.inter(
                                    color: FTColors.textSecondary,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Selection circle
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? FTColors.yellow : Colors.transparent,
                              border: Border.all(
                                color: isSelected ? FTColors.yellow : FTColors.textSecondary,
                                width: 2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: isSelected
                                ? const Icon(Icons.check, color: FTColors.navy, size: 16)
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Continue Button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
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
                  onPressed: _selectedTypes.isNotEmpty ? () {
                    ref.read(onboardingProvider.notifier).setFoodTypes(
                      _selectedTypes.toList(),
                    );
                    context.push('/plans-results');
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
                    'Continue',
                    style: GoogleFonts.poppins(
                      color: _selectedTypes.isNotEmpty ? Colors.white : FTColors.textSecondary,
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
