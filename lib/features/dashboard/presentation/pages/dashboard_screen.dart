import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/ft_colors.dart';
import '../../../../shared/widgets/ft_app_bar.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _greetCtrl;
  late AnimationController _cardCtrl;
  late Animation<double> _greetFade;
  late Animation<Offset> _greetSlide;

  final String _userName = 'Athlete';
  final int _streak = 8;
  final int _workouts = 18;
  final int _calories = 3240;

  @override
  void initState() {
    super.initState();
    _greetCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _cardCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _greetFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _greetCtrl, curve: Curves.easeOut));
    _greetSlide = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _greetCtrl, curve: Curves.easeOutBack));

    Future.delayed(const Duration(milliseconds: 200), () {
      _greetCtrl.forward();
      _cardCtrl.forward();
    });
  }

  @override
  void dispose() {
    _greetCtrl.dispose();
    _cardCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: Column(
              children: [
                FTAppBar(
                  title: 'Future Times',
                  actions: [
                    FTCircleIconBtn(
                      icon: Icons.notifications_outlined,
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => context.go('/profile'),
                      child: Container(
                        width: 44,
                        height: 44,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          gradient: FTColors.yellowGradient,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: FTColors.yellow.withOpacity(0.5),
                            width: 2,
                          ),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: FTColors.navy, size: 22),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Greeting
                        SlideTransition(
                          position: _greetSlide,
                          child: FadeTransition(
                            opacity: _greetFade,
                            child: _buildGreeting(),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Stats row
                        _buildStatsRow(),
                        const SizedBox(height: 24),

                        // Today's workout
                        _buildSectionHeader('Today\'s Workout', Icons.flash_on_rounded),
                        const SizedBox(height: 12),
                        _buildTodayWorkout(),
                        const SizedBox(height: 24),

                        // Quick actions
                        _buildSectionHeader('Quick Actions', Icons.grid_view_rounded),
                        const SizedBox(height: 12),
                        _buildQuickActions(),
                        const SizedBox(height: 24),

                        // Recent activity
                        _buildSectionHeader('Recent Activity', Icons.history_rounded),
                        const SizedBox(height: 12),
                        _buildRecentActivity(),
                      ],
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

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(gradient: FTColors.navyGradient),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    FTColors.blue.withOpacity(0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: -60,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    FTColors.yellow.withOpacity(0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? '☀️ Good Morning'
        : hour < 17
            ? '🌤 Good Afternoon'
            : '🌙 Good Evening';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: GoogleFonts.inter(
            color: FTColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: _userName,
                style: GoogleFonts.poppins(
                  color: FTColors.textPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextSpan(
                text: ' 💪',
                style: GoogleFonts.poppins(fontSize: 28),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: FTColors.yellow.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: FTColors.yellow.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.local_fire_department_rounded,
                  color: FTColors.yellow, size: 16),
              const SizedBox(width: 6),
              Text(
                '$_streak day streak — keep going!',
                style: GoogleFonts.inter(
                  color: FTColors.yellow,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {
        'label': 'Workouts',
        'value': '$_workouts',
        'sub': 'this month',
        'icon': Icons.fitness_center_rounded,
        'color': FTColors.blue,
      },
      {
        'label': 'Calories',
        'value': '$_calories',
        'sub': 'burned',
        'icon': Icons.local_fire_department_rounded,
        'color': const Color(0xFFEF4444),
      },
      {
        'label': 'Streak',
        'value': '$_streak',
        'sub': 'days',
        'icon': Icons.bolt_rounded,
        'color': FTColors.yellow,
      },
    ];

    return Row(
      children: stats.asMap().entries.map((e) {
        final s = e.value;
        final color = s['color'] as Color;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: e.key < 2 ? 10 : 0),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withOpacity(0.25), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(s['icon'] as IconData, color: color, size: 20),
                const SizedBox(height: 8),
                Text(
                  s['value'] as String,
                  style: GoogleFonts.poppins(
                    color: color,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  s['label'] as String,
                  style: GoogleFonts.inter(
                    color: FTColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  s['sub'] as String,
                  style: GoogleFonts.inter(
                    color: FTColors.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: FTColors.blue, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.poppins(
            color: FTColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildTodayWorkout() {
    return GestureDetector(
      onTap: () => context.go('/workouts'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              FTColors.blue.withOpacity(0.3),
              FTColors.blueDark.withOpacity(0.15),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: FTColors.blue.withOpacity(0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: FTColors.blue.withOpacity(0.2),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: FTColors.yellow.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'RECOMMENDED',
                      style: GoogleFonts.inter(
                        color: FTColors.yellow,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Upper Body Power',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _chip(Icons.timer_rounded, '45 min'),
                      const SizedBox(width: 8),
                      _chip(Icons.local_fire_department_rounded, '380 kcal'),
                      const SizedBox(width: 8),
                      _chip(Icons.bar_chart_rounded, 'Intermediate'),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: FTColors.blueGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: FTColors.blue.withOpacity(0.5),
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(Icons.play_arrow_rounded,
                  color: Colors.white, size: 28),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: FTColors.textSecondary, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: FTColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'icon': Icons.smart_toy_rounded,
        'label': 'AI Bot',
        'color': FTColors.blue,
        'route': '/fitness-bot',
      },
      {
        'icon': Icons.fitness_center_rounded,
        'label': 'Workouts',
        'color': const Color(0xFF22C55E),
        'route': '/workouts',
      },
      {
        'icon': Icons.trending_up_rounded,
        'label': 'Progress',
        'color': const Color(0xFFF59E0B),
        'route': '/progress',
      },
      {
        'icon': Icons.event_available_rounded,
        'label': 'Book Class',
        'color': const Color(0xFF8B5CF6),
        'route': '/class-booking',
      },
      {
        'icon': Icons.workspace_premium_rounded,
        'label': 'Membership',
        'color': FTColors.yellow,
        'route': '/membership',
      },
      {
        'icon': Icons.video_library_rounded,
        'label': 'Videos',
        'color': const Color(0xFFEF4444),
        'route': '/youtube-workouts',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.95,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: actions.length,
      itemBuilder: (context, i) {
        final a = actions[i];
        final color = a['color'] as Color;
        return GestureDetector(
          onTap: () => context.go(a['route'] as String),
          child: Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: color.withOpacity(0.25),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(a['icon'] as IconData, color: color, size: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  a['label'] as String,
                  style: GoogleFonts.inter(
                    color: FTColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRecentActivity() {
    final items = [
      {
        'title': 'Completed HIIT Workout',
        'sub': '30 minutes ago',
        'icon': Icons.local_fire_department_rounded,
        'color': const Color(0xFFEF4444),
      },
      {
        'title': 'Booked Yoga Class',
        'sub': '2 hours ago',
        'icon': Icons.event_available_rounded,
        'color': const Color(0xFF22C55E),
      },
      {
        'title': 'New Personal Record 🏆',
        'sub': 'Bench Press — 100kg',
        'icon': Icons.emoji_events_rounded,
        'color': FTColors.yellow,
      },
      {
        'title': 'Logged Nutrition',
        'sub': '2,150 kcal today',
        'icon': Icons.restaurant_menu_rounded,
        'color': FTColors.blue,
      },
    ];

    return Column(
      children: items.map((item) {
        final color = item['color'] as Color;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: FTColors.navyCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: FTColors.navyBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item['icon'] as IconData, color: color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: GoogleFonts.inter(
                        color: FTColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      item['sub'] as String,
                      style: GoogleFonts.inter(
                        color: FTColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: FTColors.textMuted, size: 20),
            ],
          ),
        );
      }).toList(),
    );
  }
}
