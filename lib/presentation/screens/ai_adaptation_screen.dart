import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/ft_colors.dart';

class AiAdaptationScreen extends StatefulWidget {
  const AiAdaptationScreen({super.key});

  @override
  State<AiAdaptationScreen> createState() => _AiAdaptationScreenState();
}

class _AiAdaptationScreenState extends State<AiAdaptationScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _orbit = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();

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
      body: Stack(
        children: [
          // Background glow effects
          Positioned(
            top: -150, right: -150,
            child: Container(
              width: 400, height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [FTColors.blue.withOpacity(0.12), Colors.transparent],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100, left: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [FTColors.blue.withOpacity(0.08), Colors.transparent],
                ),
              ),
            ),
          ),
          
          SafeArea(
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
                            context.go('/help-life-screen');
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
                      _buildProgressTracker(16, 21),
                    ],
                  ),
                ),

                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: FTColors.textPrimary,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                      children: const [
                        TextSpan(text: 'Our AI will '),
                        TextSpan(
                          text: 'always adapt ',
                          style: TextStyle(color: FTColors.blue),
                        ),
                        TextSpan(text: 'to your progress for optimal results'),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 50),
                
                // Spectacular orbit UI: icons slowly rotate around the bot.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    height: 330,
                    child: AnimatedBuilder(
                      animation: _orbit,
                      builder: (context, _) {
                        final a = _orbit.value * math.pi * 2;
                        // Use a slightly flattened orbit so items stay inside safe vertical bounds.
                        final radiusX = 140.0;
                        final radiusY = 105.0;
                        final positions = <({double dx, double dy, String asset, String label})>[
                          (dx: math.cos(a) * radiusX, dy: math.sin(a) * radiusY, asset: 'assets/icons/fire.svg', label: 'Burn'),
                          (dx: math.cos(a + 1.05) * radiusX, dy: math.sin(a + 1.05) * radiusY, asset: 'assets/icons/timer.svg', label: 'Track'),
                          (dx: math.cos(a + 2.10) * radiusX, dy: math.sin(a + 2.10) * radiusY, asset: 'assets/icons/heartbeat.svg', label: 'Health'),
                          (dx: math.cos(a + 3.15) * radiusX, dy: math.sin(a + 3.15) * radiusY, asset: 'assets/icons/barbell.svg', label: 'Lift'),
                          (dx: math.cos(a + 4.20) * radiusX, dy: math.sin(a + 4.20) * radiusY, asset: 'assets/icons/pint-glass.svg', label: 'Hydrate'),
                          (dx: math.cos(a + 5.25) * radiusX, dy: math.sin(a + 5.25) * radiusY, asset: 'assets/icons/robot.svg', label: 'AI'),
                        ];

                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 250,
                              height: 250,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    FTColors.blue.withOpacity(0.16),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: 220,
                              height: 220,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: FTColors.blue.withOpacity(0.45),
                                    blurRadius: 55,
                                    spreadRadius: 6,
                                    offset: const Offset(0, 14),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(28.0),
                                child: Image.asset(
                                  'assets/images/gymbot_logo.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.smart_toy,
                                    size: 100,
                                    color: FTColors.blue,
                                  ),
                                ),
                              ),
                            ),
                            for (final p in positions)
                              Transform.translate(
                                offset: Offset(p.dx, p.dy),
                                child: _OrbitItem(asset: p.asset, label: p.label),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                
                const Spacer(),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Your personalized workout plan will make sure you are making consistent progress.',
                    style: GoogleFonts.poppins(
                      color: FTColors.textSecondary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Continue Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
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
                      onPressed: () {
                        context.push('/training-days');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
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

  Widget _buildGridIcon(String asset, String label) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: FTColors.blue.withOpacity(0.12),
            shape: BoxShape.circle,
            border: Border.all(
              color: FTColors.blue.withOpacity(0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: FTColors.blue.withOpacity(0.05),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: SvgPicture.asset(
            asset,
            colorFilter: const ColorFilter.mode(FTColors.blue, BlendMode.srcIn),
            placeholderBuilder: (_) => const Icon(
              Icons.fitness_center,
              color: FTColors.blue,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            color: FTColors.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }
}

class _OrbitItem extends StatelessWidget {
  const _OrbitItem({required this.asset, required this.label});
  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 62,
          height: 62,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: FTColors.blue.withOpacity(0.12),
            shape: BoxShape.circle,
            border: Border.all(
              color: FTColors.blue.withOpacity(0.25),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: FTColors.blue.withOpacity(0.18),
                blurRadius: 16,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: SvgPicture.asset(
            asset,
            colorFilter: const ColorFilter.mode(FTColors.blue, BlendMode.srcIn),
            placeholderBuilder: (_) => const Icon(
              Icons.bolt_rounded,
              color: FTColors.blue,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            color: FTColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
