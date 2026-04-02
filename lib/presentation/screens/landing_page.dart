import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';

class LandingPage extends ConsumerStatefulWidget {
  const LandingPage({super.key});

  @override
  ConsumerState<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends ConsumerState<LandingPage>
    with TickerProviderStateMixin {
  late AnimationController _heroCtrl;
  late AnimationController _orbCtrl;
  late AnimationController _featCtrl;
  late AnimationController _statsCtrl;
  late Animation<double> _heroFade;
  late Animation<Offset> _heroSlide;
  late Animation<double> _featFade;
  late Animation<Offset> _featSlide;
  late Animation<double> _statsScale;

  @override
  void initState() {
    super.initState();

    _orbCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _heroCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _featCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _statsCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _heroFade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut));
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOutBack));

    _featFade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _featCtrl, curve: Curves.easeOut));
    _featSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _featCtrl, curve: Curves.easeOut));

    _statsScale = Tween<double>(begin: 0.85, end: 1.0)
        .animate(CurvedAnimation(parent: _statsCtrl, curve: Curves.easeOutBack));

    _runAnimations();
  }

  Future<void> _runAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _heroCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _featCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _statsCtrl.forward();
  }

  @override
  void dispose() {
    _heroCtrl.dispose();
    _orbCtrl.dispose();
    _featCtrl.dispose();
    _statsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          // Animated orb background
          _buildOrbBackground(),

          // Content
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  _buildHeroSection(),
                  _buildFeaturesSection(),
                  _buildStatsSection(),
                  _buildCTASection(),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Animated Orb Background ──────────────────────────────────────────────────
  Widget _buildOrbBackground() {
    return AnimatedBuilder(
      animation: _orbCtrl,
      builder: (context, _) {
        final t = _orbCtrl.value;
        return Stack(
          children: [
            // Base gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF060D1A), Color(0xFF0B1120), Color(0xFF060D1A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            // Blue orb top-right
            Positioned(
              top: -80 + 30 * math.sin(t * 2 * math.pi),
              right: -60 + 20 * math.cos(t * 2 * math.pi),
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      FTColors.blue.withOpacity(0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Yellow orb bottom-left
            Positioned(
              bottom: 200 + 40 * math.cos(t * 2 * math.pi),
              left: -80 + 30 * math.sin(t * 2 * math.pi),
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      FTColors.yellow.withOpacity(0.1),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Small blue accent mid
            Positioned(
              top: 400 + 20 * math.sin(t * 3 * math.pi),
              right: 40,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      FTColors.blueLight.withOpacity(0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ── Hero Section ─────────────────────────────────────────────────────────────
  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: FadeTransition(
        opacity: _heroFade,
        child: SlideTransition(
          position: _heroSlide,
          child: Column(
            children: [
              // Logo container
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  gradient: FTColors.blueGradient,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.5),
                      blurRadius: 40,
                      spreadRadius: 8,
                    ),
                    BoxShadow(
                      color: FTColors.yellow.withOpacity(0.15),
                      blurRadius: 60,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.fitness_center_rounded,
                      color: Colors.white,
                      size: 52,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Brand name
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'FUTURE ',
                      style: GoogleFonts.poppins(
                        color: FTColors.textPrimary,
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                        height: 1.1,
                        shadows: [
                          Shadow(
                            color: FTColors.blue.withOpacity(0.6),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: 'TIMES',
                      style: GoogleFonts.poppins(
                        color: FTColors.yellow,
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                        height: 1.1,
                        shadows: [
                          Shadow(
                            color: FTColors.yellow.withOpacity(0.5),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'GYM & WELLNESS HUB',
                style: GoogleFonts.inter(
                  color: FTColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 20),

              // Tagline pill
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: FTColors.blue.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: FTColors.blue.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_awesome_rounded,
                            color: FTColors.yellow, size: 14),
                        const SizedBox(width: 8),
                        Text(
                          'AI-Powered Premium Fitness Experience',
                          style: GoogleFonts.inter(
                            color: FTColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'Transform your body with personalised AI workouts,\nsmart nutrition, and real-time progress tracking.',
                style: GoogleFonts.inter(
                  color: FTColors.textSecondary,
                  fontSize: 16,
                  height: 1.6,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),

              // CTA Buttons
              Column(
                children: [
                  // Primary CTA
                  GestureDetector(
                    onTap: () => context.go('/gender-selection'),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        gradient: FTColors.blueGradient,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: FTColors.blue.withOpacity(0.5),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.rocket_launch_rounded,
                              color: Colors.white, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            'Start Your Journey',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Secondary CTA
                  GestureDetector(
                    onTap: () => context.go('/dashboard'),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: FTColors.yellow.withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.dashboard_rounded,
                              color: FTColors.yellow, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            'Explore Dashboard',
                            style: GoogleFonts.poppins(
                              color: FTColors.yellow,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Sign in link
                  GestureDetector(
                    onTap: () => context.go('/auth'),
                    child: Text(
                      'Already a member? Sign In →',
                      style: GoogleFonts.inter(
                        color: FTColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Features Section ─────────────────────────────────────────────────────────
  Widget _buildFeaturesSection() {
    final features = [
      {
        'icon': Icons.smart_toy_rounded,
        'title': 'AI Fitness Bot',
        'desc': 'ChatGPT-style coaching with saved conversations and personalised plans',
        'color': FTColors.blue,
      },
      {
        'icon': Icons.fitness_center_rounded,
        'title': 'Workout Library',
        'desc': '50+ premium programmes from beginner HIIT to advanced powerlifting',
        'color': const Color(0xFF22C55E),
      },
      {
        'icon': Icons.restaurant_menu_rounded,
        'title': 'Smart Nutrition',
        'desc': 'Personalised meal plans, macro tracking, and diet scheduling',
        'color': const Color(0xFFF59E0B),
      },
      {
        'icon': Icons.trending_up_rounded,
        'title': 'Progress Analytics',
        'desc': 'Charts, body metrics, strength gains and badge achievements',
        'color': const Color(0xFF8B5CF6),
      },
      {
        'icon': Icons.event_available_rounded,
        'title': 'Class Booking',
        'desc': 'Book gym classes, yoga, HIIT, and personal training sessions',
        'color': const Color(0xFFEF4444),
      },
      {
        'icon': Icons.video_library_rounded,
        'title': 'Video Workouts',
        'desc': 'Premium workout videos with trainers and YouTube integration',
        'color': FTColors.yellow,
      },
    ];

    return FadeTransition(
      opacity: _featFade,
      child: SlideTransition(
        position: _featSlide,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
          child: Column(
            children: [
              _sectionLabel('WHY FUTURE TIMES?'),
              const SizedBox(height: 8),
              Text(
                'Everything you need.\nNothing you don\'t.',
                style: GoogleFonts.poppins(
                  color: FTColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              ...features.map((f) => _featureCard(f)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureCard(Map<String, dynamic> f) {
    final color = f['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: FTColors.navyCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: FTColors.navyBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(f['icon'] as IconData, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  f['title'] as String,
                  style: GoogleFonts.poppins(
                    color: FTColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  f['desc'] as String,
                  style: GoogleFonts.inter(
                    color: FTColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded,
              color: color.withOpacity(0.6), size: 22),
        ],
      ),
    );
  }

  // ── Stats Section ─────────────────────────────────────────────────────────────
  Widget _buildStatsSection() {
    return ScaleTransition(
      scale: _statsScale,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FTColors.blue.withOpacity(0.2),
                FTColors.blue.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: FTColors.blue.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              _sectionLabel('TRUSTED BY ATHLETES'),
              const SizedBox(height: 6),
              Text(
                'Join the Community',
                style: GoogleFonts.poppins(
                  color: FTColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  _statItem('50K+', 'Active Users'),
                  _divider(),
                  _statItem('4.9★', 'App Rating'),
                  _divider(),
                  _statItem('2M+', 'Workouts Done'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              color: FTColors.yellow,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              color: FTColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 40,
      color: FTColors.navyBorder,
    );
  }

  // ── Final CTA ─────────────────────────────────────────────────────────────────
  Widget _buildCTASection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
      child: Column(
        children: [
          Text(
            'Ready to Transform?',
            style: GoogleFonts.poppins(
              color: FTColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'Thousands of athletes have already started.\nYour turn.',
            style: GoogleFonts.inter(
              color: FTColors.textSecondary,
              fontSize: 15,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () => context.go('/gender-selection'),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                gradient: FTColors.blueYellowGradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: FTColors.blue.withOpacity(0.4),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Text(
                'GET STARTED FREE',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: FTColors.yellow.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FTColors.yellow.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: FTColors.yellow,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
