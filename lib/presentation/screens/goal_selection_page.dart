import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class GoalSelectionPage extends ConsumerStatefulWidget {
  const GoalSelectionPage({super.key});

  @override
  ConsumerState<GoalSelectionPage> createState() => _GoalSelectionPageState();
}

class _GoalSelectionPageState extends ConsumerState<GoalSelectionPage> {
  String? _selectedGoal;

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
            backgroundColor: FTColors.navyBorder,
            valueColor: const AlwaysStoppedAnimation<Color>(FTColors.blue),
          ),
        ),
        Text(
          '$step',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gender = ref.watch(onboardingProvider).gender;
    final isFemale = gender.toLowerCase() == 'female';

    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          // Background Glows
          Positioned(
            top: -100, right: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [FTColors.blue.withOpacity(0.15), Colors.transparent],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Nav
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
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
                      _buildProgressTracker(4, 21),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'What\'s your goal?',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      _buildGoalCard(
                        'Gain muscle',
                        isFemale ? 'assets/images/febuild_muscle.png' : 'assets/images/build_muscle.png',
                        'muscle_gain',
                      ),
                      const SizedBox(height: 16),
                      _buildGoalCard(
                        'Lose weight',
                        isFemale ? 'assets/images/felose_weight.png' : 'assets/images/lose_weight.png',
                        'weight_loss',
                      ),
                    ],
                  ),
                ),
                
                // Continue Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: _selectedGoal != null ? FTColors.blueGradient : null,
                      color: _selectedGoal != null ? null : FTColors.navyCard,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: _selectedGoal != null ? [
                        BoxShadow(
                          color: FTColors.blue.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        )
                      ] : [],
                    ),
                    child: ElevatedButton(
                      onPressed: _selectedGoal != null ? () {
                         ref.read(onboardingProvider.notifier).setGoal(_selectedGoal!);
                         context.go('/body-type-selection');
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        disabledForegroundColor: FTColors.textSecondary,
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          color: _selectedGoal != null ? Colors.white : FTColors.textSecondary,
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
        ],
      ),
    );
  }

  Widget _buildGoalCard(String label, String assetPath, String id) {
    final isSelected = _selectedGoal == id;
    
    return GestureDetector(
      onTap: () {
        setState(() => _selectedGoal = id);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 180,
        decoration: BoxDecoration(
          color: isSelected ? FTColors.navyCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? FTColors.blue : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: FTColors.blue.withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          ] : [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: isSelected ? FTColors.textPrimary : Colors.black87,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.asset(
                  assetPath,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                right: 20,
                top: 20,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: FTColors.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: FTColors.navy, size: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
