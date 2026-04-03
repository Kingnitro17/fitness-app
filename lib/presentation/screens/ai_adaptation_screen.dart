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
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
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
      body: Stack(
        children: [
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
                      _buildProgressTracker(11, 11),
                    ],
                  ),
                ),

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
                
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background glow
                        Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.02),
                            boxShadow: [
                              BoxShadow(
                                color: FTColors.blue.withOpacity(0.05),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),
                        
                        // Center GymBot Logo
                        SvgPicture.asset(
                          'assets/images/gymbot_logo.svg',
                          width: 150,
                          height: 150,
                          // If it is a line art logo
                          colorFilter: const ColorFilter.mode(FTColors.blue, BlendMode.srcIn),
                        ),
                        
                        // Rotating Icons
                        RotationTransition(
                          turns: _rotationController,
                          child: SizedBox(
                            width: 280,
                            height: 280,
                            child: Stack(
                              children: [
                                _buildOrbitIcon('assets/icons/fire.svg', Alignment.topCenter),
                                _buildOrbitIcon('assets/icons/timer.svg', Alignment.centerRight),
                                _buildOrbitIcon('assets/icons/robot.svg', Alignment.bottomCenter), // Replacing clipboard with robot for now since it was requested
                                _buildOrbitIcon('assets/icons/pint-glass.svg', Alignment.bottomRight),
                                _buildOrbitIcon('assets/icons/heartbeat.svg', Alignment.bottomLeft),
                                _buildOrbitIcon('assets/icons/barbell.svg', Alignment.centerLeft),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Your personalized workout plan will make sure you are making consistent progress.',
                    style: GoogleFonts.poppins(
                      color: FTColors.textSecondary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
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
                         // Finish onboarding and go to dashboard
                         context.go('/dashboard');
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

  Widget _buildOrbitIcon(String asset, Alignment alignment) {
    return Align(
      alignment: alignment,
      child: RotationTransition(
        turns: Tween(begin: 1.0, end: 0.0).animate(_rotationController), // Counter-rotate to stay upright
        child: Container(
          width: 44,
          height: 44,
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: FTColors.blue,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            asset,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
