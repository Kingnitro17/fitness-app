import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';

class AgeSelectionScreen extends ConsumerStatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  ConsumerState<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends ConsumerState<AgeSelectionScreen> {
  String _agePattern = "";

  void _onKeyPress(String key) {
    setState(() {
      if (key == "⌫") {
        if (_agePattern.isNotEmpty) {
          _agePattern = _agePattern.substring(0, _agePattern.length - 1);
        }
      } else {
        if (_agePattern.length < 2) {
          _agePattern += key;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final intAge = int.tryParse(_agePattern) ?? 0;
    final isValid = _agePattern.isNotEmpty && intAge >= 10 && intAge <= 99;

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
                // Top Nav
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: FTColors.glassNavy(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back_ios_new, color: FTColors.textPrimary, size: 20),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'How old are you?',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ),
                
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _agePattern.isEmpty ? '0' : _agePattern,
                          style: GoogleFonts.poppins(
                            color: _agePattern.isEmpty ? FTColors.textSecondary.withOpacity(0.3) : FTColors.textPrimary,
                            fontSize: 100,
                            height: 1,
                            fontWeight: FontWeight.w800,
                            shadows: isValid ? [
                              Shadow(
                                color: FTColors.blue.withOpacity(0.5),
                                blurRadius: 30,
                              )
                            ] : [],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'years',
                          style: GoogleFonts.poppins(
                            color: FTColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Continue Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 56,
                    decoration: BoxDecoration(
                      color: isValid ? Colors.white : FTColors.navyCard,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: isValid ? [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ] : [],
                    ),
                    child: ElevatedButton(
                      onPressed: isValid ? () {
                         context.go('/goal-selection');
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
                          color: isValid ? Colors.black : FTColors.textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Glassmorphic Dialpad overlay
                Container(
                  color: FTColors.navyCard.withOpacity(0.7),
                  padding: const EdgeInsets.only(top: 24, bottom: 32, left: 24, right: 24),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDialKey("1"), _buildDialKey("2"), _buildDialKey("3"),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDialKey("4"), _buildDialKey("5"), _buildDialKey("6"),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDialKey("7"), _buildDialKey("8"), _buildDialKey("9"),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDialKey(""), _buildDialKey("0"), _buildDialKey("⌫"),
                        ],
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

  Widget _buildDialKey(String key) {
    if (key.isEmpty) return const SizedBox(width: 80, height: 60);

    return GestureDetector(
      onTap: () => _onKeyPress(key),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 80,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            alignment: Alignment.center,
            child: Text(
              key,
              style: GoogleFonts.inter(
                color: FTColors.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
