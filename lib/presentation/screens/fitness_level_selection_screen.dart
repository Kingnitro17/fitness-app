import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../features/profile/domain/entities/user_profile.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/onboarding/gradient_button.dart';

class FitnessLevelSelectionScreen extends ConsumerStatefulWidget {
  const FitnessLevelSelectionScreen({super.key});

  @override
  ConsumerState<FitnessLevelSelectionScreen> createState() => _FitnessLevelSelectionScreenState();
}

class _FitnessLevelSelectionScreenState extends ConsumerState<FitnessLevelSelectionScreen>
    with TickerProviderStateMixin {
  late AnimationController _lottieController;
  late AnimationController _fadeController;
  FitnessLevel? selectedFitnessLevel;
  
  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeController.forward();
    _lottieController.repeat();
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Progress Indicator
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: 0.5,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '50%',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 40),
                
                // Lottie Animation
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Lottie.network(
                      'https://assets2.lottiefiles.com/packages/lf20_t9gkkxdw.json',
                      controller: _lottieController,
                      height: 150,
                    ),
                  ),
                ),
                
                // Title
                Text(
                  'What\'s your fitness level?',
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 12),
                
                Text(
                  'Be honest - this helps us customize your workout intensity',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                // Fitness Level Options
                Expanded(
                  flex: 3,
                  child: AnimationLimiter(
                    child: Column(
                      children: AnimationConfiguration.toStaggeredList(
                        duration: const Duration(milliseconds: 375),
                        childAnimationBuilder: (child) => SlideAnimation(
                          verticalOffset: 50.0,
                          child: FadeInAnimation(child: child),
                        ),
                        children: FitnessLevel.values.map((level) {
                          final isSelected = selectedFitnessLevel == level;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedFitnessLevel = level;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: isSelected
                                      ? const LinearGradient(
                                          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                                        )
                                      : LinearGradient(
                                          colors: [
                                            Colors.white.withOpacity(0.1),
                                            Colors.white.withOpacity(0.05),
                                          ],
                                        ),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : Colors.white.withOpacity(0.2),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    if (isSelected)
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.4),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // Level Icon
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Colors.white.withOpacity(0.3)
                                            : Colors.white.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      child: Icon(
                                        _getFitnessLevelIcon(level),
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                    
                                    const SizedBox(width: 16),
                                    
                                    // Level Info
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            level.displayName,
                                            style: GoogleFonts.poppins(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            _getFitnessLevelDescription(level),
                                            style: GoogleFonts.inter(
                                              fontSize: 14,
                                              color: Colors.white.withOpacity(0.7),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Selection Indicator
                                    if (isSelected)
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Color(0xFF667EEA),
                                          size: 16,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Continue Button
                GradientButton(
                  text: 'Continue',
                  onPressed: selectedFitnessLevel != null
                      ? () {
                          context.push('/goal-selection');
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getFitnessLevelIcon(FitnessLevel level) {
    switch (level) {
      case FitnessLevel.beginner:
        return Icons.emoji_events_outlined;
      case FitnessLevel.intermediate:
        return Icons.star_outline;
      case FitnessLevel.advanced:
        return Icons.military_tech;
      case FitnessLevel.elite:
        return Icons.workspace_premium;
    }
  }

  String _getFitnessLevelDescription(FitnessLevel level) {
    switch (level) {
      case FitnessLevel.beginner:
        return 'Just starting your fitness journey';
      case FitnessLevel.intermediate:
        return 'Consistent with some experience';
      case FitnessLevel.advanced:
        return 'Experienced and knowledgeable';
      case FitnessLevel.elite:
        return 'Professional level athlete';
    }
  }
}
