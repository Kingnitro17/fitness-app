import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../../core/theme/gym_theme.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onComplete;
  
  const SplashScreen({super.key, required this.onComplete});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _ring1Controller;
  late AnimationController _ring2Controller;
  late AnimationController _particleController;
  late AnimationController _textController;
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _ring1Controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );
    
    _ring2Controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    );
    
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _progressController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _startAnimationSequence();
  }

  void _startAnimationSequence() async {
    // Drop animation
    await Future.delayed(const Duration(milliseconds: 300));
    await _logoController.forward();
    
    // Start continuous rotations
    _ring1Controller.repeat();
    _ring2Controller.repeat(reverse: true);
    _particleController.repeat();
    
    // Text fade in
    await Future.delayed(const Duration(milliseconds: 200));
    _textController.forward();
    
    // Progress bar
    _progressController.forward();
    
    // Complete after 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    widget.onComplete();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _ring1Controller.dispose();
    _ring2Controller.dispose();
    _particleController.dispose();
    _textController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary;

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Logo Container
            SizedBox(
              width: 200,
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer rotating ring
                  AnimatedBuilder(
                    animation: _ring1Controller,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _ring1Controller.value * 2 * math.pi,
                        child: Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: GymColors.primary.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
                  // Inner rotating ring
                  AnimatedBuilder(
                    animation: _ring2Controller,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: -_ring2Controller.value * 2 * math.pi,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: GymColors.blue.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
                  // Orbiting particles
                  ...List.generate(3, (index) {
                    return AnimatedBuilder(
                      animation: _particleController,
                      builder: (context, child) {
                        final angle = (_particleController.value + index / 3) * 2 * math.pi;
                        final radius = 80.0;
                        return Transform.translate(
                          offset: Offset(
                            math.cos(angle) * radius,
                            math.sin(angle) * radius,
                          ),
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: GymColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      },
                    );
                  }),
                  
                  // Logo with drop animation
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      final dropAnimation = Tween<double>(begin: -100, end: 0).animate(
                        CurvedAnimation(
                          parent: _logoController,
                          curve: const Interval(0.0, 0.6, curve: Curves.bounceOut),
                        ),
                      );
                      final scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
                        CurvedAnimation(
                          parent: _logoController,
                          curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
                        ),
                      );
                      final pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
                        CurvedAnimation(
                          parent: _logoController,
                          curve: const Interval(0.6, 1.0, curve: Curves.easeInOut),
                        ),
                      );
                      
                      return Transform.translate(
                        offset: Offset(0, dropAnimation.value),
                        child: Transform.scale(
                          scale: scaleAnimation.value * pulseAnimation.value,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              gradient: GymColors.primaryGradient,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: GymColors.primary.withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.fitness_center,
                              color: GymColors.dark,
                              size: 50,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Logo Text
            FadeTransition(
              opacity: _textController,
              child: Column(
                children: [
                  Text(
                    'FUTURE TIMES',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    'GYM',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: GymColors.primary,
                      letterSpacing: 4,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 60),
            
            // Loading Progress
            SizedBox(
              width: 200,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _progressController.value,
                      backgroundColor: isDark 
                        ? GymColors.darkBgSecondary 
                        : GymColors.bgSecondary,
                      valueColor: const AlwaysStoppedAnimation(GymColors.primary),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedBuilder(
                    animation: _progressController,
                    builder: (context, child) {
                      return Text(
                        'Loading... ${(_progressController.value * 100).toInt()}%',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
