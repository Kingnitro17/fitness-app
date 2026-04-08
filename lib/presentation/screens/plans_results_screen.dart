import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class PlansResultsScreen extends ConsumerStatefulWidget {
  const PlansResultsScreen({super.key});

  @override
  ConsumerState<PlansResultsScreen> createState() => _PlansResultsScreenState();
}

class _PlansResultsScreenState extends ConsumerState<PlansResultsScreen>
    with TickerProviderStateMixin {
  // Animated progress values
  late AnimationController _animationController;
  late List<Animation<double>> _progressAnimations;
  
  // Carousel controller
  late PageController _pageController;
  int _currentPage = 0;

  // Testimonials data with 6 cards - temp placeholder images and stars
  final List<Map<String, dynamic>> _testimonials = [
    {
      'name': 'Tatenda Moyo',
      'result': '-15 kg',
      'image': 'assets/images/avatar1.png',
      'text': '"The community here is amazing. I\'ve made friends and achieved fitness goals I never thought possible. Highly recommend Future Times to everyone!"',
      'stars': 5,
      'member': '1 year member',
    },
    {
      'name': 'Nicole Smith',
      'result': '-12 kg',
      'image': 'assets/images/avatar2.png',
      'text': '"The effective routines fit my schedule and helped me lose 12 kg and regain confidence. The AI coach is incredible!"',
      'stars': 5,
      'member': '8 months member',
    },
    {
      'name': 'Mike Johnson',
      'result': '+8 kg muscle',
      'image': 'assets/images/avatar3.png',
      'text': '"The muscle building plan helped me gain 8 kg of lean mass in just 6 months. Best investment in my health!"',
      'stars': 4,
      'member': '2 year member',
    },
    {
      'name': 'Sarah Chen',
      'result': '-22 kg',
      'image': 'assets/images/avatar4.png',
      'text': '"After trying countless diets, Future Times finally gave me a sustainable approach. Down 22kg and feeling fantastic!"',
      'stars': 5,
      'member': '1.5 year member',
    },
    {
      'name': 'David Okonkwo',
      'result': '+5 kg muscle',
      'image': 'assets/images/avatar5.png',
      'text': '"The personalized workout plans adapted perfectly to my progress. I\'ve never felt stronger or more confident!"',
      'stars': 5,
      'member': '6 months member',
    },
    {
      'name': 'Lisa Thompson',
      'result': '-18 kg',
      'image': 'assets/images/avatar6.png',
      'text': '"From struggling with basic exercises to running 5k runs. Future Times transformed my life completely!"',
      'stars': 5,
      'member': '1 year member',
    },
  ];

  // Progress values that will animate
  double yourGoalPercent = 0;
  double aboutYouPercent = 0;
  double fitnessAnalysisPercent = 0;
  double lifestyleAnalysisPercent = 0;
  double planSetupPercent = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    
    _pageController = PageController(
      viewportFraction: 0.85,
      initialPage: 0,
    );
    
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });

    // Create staggered animations for each progress bar
    _progressAnimations = [
      // Your Goal - loads first (0-20% of animation)
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.0, 0.2, curve: Curves.easeOutCubic),
        ),
      ),
      // About You - loads second (20-45% of animation)
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.2, 0.45, curve: Curves.easeOutCubic),
        ),
      ),
      // Fitness Analysis - loads third (45-65% of animation)
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.45, 0.65, curve: Curves.easeOutCubic),
        ),
      ),
      // Lifestyle Analysis - loads fourth (65-85% of animation)
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.65, 0.85, curve: Curves.easeOutCubic),
        ),
      ),
      // Plan Setup - loads last (85-100% of animation)
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.85, 1.0, curve: Curves.easeOutCubic),
        ),
      ),
    ];

    _animationController.addListener(() {
      setState(() {
        yourGoalPercent = _progressAnimations[0].value;
        aboutYouPercent = _progressAnimations[1].value;
        fitnessAnalysisPercent = _progressAnimations[2].value;
        lifestyleAnalysisPercent = _progressAnimations[3].value;
        planSetupPercent = _progressAnimations[4].value;
      });
    });

    // Start animation after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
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

  Widget _buildProgressRow(String label, double animatedPercent, int targetPercent, Color color) {
    final currentPercent = (animatedPercent * targetPercent).round();
    final isLoading = animatedPercent < 1.0 && targetPercent > 0;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                color: FTColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Row(
            children: [
              if (isLoading)
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              if (isLoading) const SizedBox(width: 8),
              Text(
                '$currentPercent%',
                style: GoogleFonts.inter(
                  color: isLoading ? color : FTColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(double animatedPercent, int targetPercent, Color color) {
    final widthFactor = animatedPercent * (targetPercent / 100);
    
    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: FTColors.glassNavy(0.3),
        borderRadius: BorderRadius.circular(2),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: widthFactor.clamp(0, 1),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color,
                color.withOpacity(0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(2),
            boxShadow: widthFactor > 0 ? [
              BoxShadow(
                color: color.withOpacity(0.5),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ] : null,
          ),
        ),
      ),
    );
  }

  Widget _buildStars(int count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < count ? Icons.star : Icons.star_border,
          color: index < count ? Colors.amber : FTColors.textSecondary.withOpacity(0.3),
          size: 14,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get onboarding data for progress calculation
    final onboardingData = ref.watch(onboardingProvider);
    
    // Target progress percentages
    final targetYourGoal = 100;
    final targetAboutYou = onboardingData.name.isNotEmpty && onboardingData.gender.isNotEmpty ? 100 : 60;
    final targetFitness = onboardingData.fitnessLevel.isNotEmpty && onboardingData.experience.isNotEmpty ? 100 : 70;
    final targetLifestyle = onboardingData.foodTypes.isNotEmpty && onboardingData.sleepHours.isNotEmpty ? 100 : 75;
    final targetPlanSetup = onboardingData.trainingDays.isNotEmpty && onboardingData.goal.isNotEmpty ? 100 : 80;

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
                        context.go('/food-type-selection');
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
                  _buildProgressTracker(20, 21),
                ],
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Plans for real results\n',
                      style: GoogleFonts.poppins(
                        color: FTColors.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    TextSpan(
                      text: 'tailored for you',
                      style: GoogleFonts.poppins(
                        color: FTColors.blue,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Animated Progress Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: FTColors.glassNavy(0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: FTColors.navyBorder),
                  boxShadow: [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildProgressRow('Your Goal', yourGoalPercent, targetYourGoal, FTColors.blue),
                    _buildProgressBar(yourGoalPercent, targetYourGoal, FTColors.blue),
                    _buildProgressRow('About You', aboutYouPercent, targetAboutYou, FTColors.blue),
                    _buildProgressBar(aboutYouPercent, targetAboutYou, FTColors.blue),
                    _buildProgressRow('Fitness Analysis', fitnessAnalysisPercent, targetFitness, FTColors.textSecondary),
                    _buildProgressBar(fitnessAnalysisPercent, targetFitness, FTColors.textSecondary),
                    _buildProgressRow('Lifestyle Analysis', lifestyleAnalysisPercent, targetLifestyle, FTColors.textSecondary),
                    _buildProgressBar(lifestyleAnalysisPercent, targetLifestyle, FTColors.textSecondary),
                    _buildProgressRow('Plan Setup', planSetupPercent, targetPlanSetup, FTColors.textSecondary),
                    _buildProgressBar(planSetupPercent, targetPlanSetup, FTColors.textSecondary),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Success Stories Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Icon(Icons.format_quote, color: FTColors.blue.withOpacity(0.5), size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Success Stories',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),

            // Testimonials Carousel - PageView with manual swipe
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _testimonials.length,
                itemBuilder: (context, index) {
                  final testimonial = _testimonials[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            FTColors.glassNavy(0.5),
                            FTColors.glassNavy(0.2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: FTColors.blue.withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: FTColors.blue.withOpacity(0.15),
                            blurRadius: 30,
                            spreadRadius: 5,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Stars
                          _buildStars(testimonial['stars']),
                          const SizedBox(height: 20),
                          // Quote Icon
                          Icon(
                            Icons.format_quote,
                            color: FTColors.blue.withOpacity(0.3),
                            size: 32,
                          ),
                          const SizedBox(height: 12),
                          // Quote
                          Expanded(
                            child: Text(
                              testimonial['text'],
                              style: GoogleFonts.inter(
                                color: FTColors.textSecondary,
                                fontSize: 15,
                                height: 1.7,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 6,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Circular Avatar and Info
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: FTColors.blue.withOpacity(0.6),
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: FTColors.blue.withOpacity(0.3),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Container(
                                    width: 64,
                                    height: 64,
                                    color: FTColors.glassNavy(0.5),
                                    child: Image.asset(
                                      testimonial['image'],
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Icon(
                                        Icons.person,
                                        size: 36,
                                        color: FTColors.blue,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    testimonial['name'],
                                    style: GoogleFonts.poppins(
                                      color: FTColors.textPrimary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: FTColors.blue.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: FTColors.blue.withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      testimonial['result'],
                                      style: GoogleFonts.inter(
                                        color: FTColors.blue,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    testimonial['member'],
                                    style: GoogleFonts.inter(
                                      color: FTColors.textSecondary.withOpacity(0.7),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Bullet Pagination Indicator
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_testimonials.length, (index) {
                final isActive = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? FTColors.blue : FTColors.textSecondary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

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
                  onPressed: () {
                    context.push('/tired-lunchtime');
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
    );
  }
}
