import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class GenderSelectionPage extends ConsumerStatefulWidget {
  const GenderSelectionPage({super.key});

  @override
  ConsumerState<GenderSelectionPage> createState() => _GenderSelectionPageState();
}

class _GenderSelectionPageState extends ConsumerState<GenderSelectionPage> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          // Ambient Glows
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
                // Nav & Progress
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 44), // alignment spacer
                      _buildProgressTracker(1, 21),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to Future Times.',
                        style: GoogleFonts.inter(
                          color: FTColors.textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'What\'s your gender?',
                        style: GoogleFonts.poppins(
                          color: FTColors.textPrimary,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      _buildGenderCard('Female', 'assets/images/female.png'),
                      const SizedBox(height: 16),
                      _buildGenderCard('Male', 'assets/images/male.png'),
                      const SizedBox(height: 16),
                      _buildGenderCard('Other', null),
                    ],
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Continue Button
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: _selectedGender != null ? FTColors.blueGradient : null,
                          color: _selectedGender != null ? null : FTColors.navyCard,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: _selectedGender != null ? [
                            BoxShadow(
                              color: FTColors.blue.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            )
                          ] : [],
                        ),
                        child: ElevatedButton(
                          onPressed: _selectedGender != null ? () {
                            ref.read(onboardingProvider.notifier).setGender(_selectedGender!);
                            context.go('/age-selection');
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
                              color: _selectedGender != null ? Colors.white : FTColors.textSecondary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      Text(
                        'Already have an account?',
                        style: GoogleFonts.inter(
                          color: FTColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () => context.go('/auth'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: FTColors.textPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: BorderSide(color: FTColors.navyBorder),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Log In',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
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
        ],
      ),
    );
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

  Widget _buildGenderCard(String label, String? assetPath) {
    final isSelected = _selectedGender == label;
    
    return GestureDetector(
      onTap: () {
        setState(() => _selectedGender = label);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: assetPath != null ? 140 : 80,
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
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            if (assetPath != null)
              Align(
                alignment: Alignment.bottomRight,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.asset(
                    assetPath,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            if (isSelected)
              Positioned(
                right: 20,
                top: assetPath != null ? 58 : 28,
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
