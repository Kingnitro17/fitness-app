import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/ft_colors.dart';
import '../../../../shared/widgets/ft_app_bar.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          _buildBg(),
          SafeArea(
            child: Column(
              children: [
                FTAppBar(
                  title: 'Progress',
                  actions: [
                    FTCircleIconBtn(
                      icon: Icons.add_rounded,
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                const SizedBox(height: 8),
                // Summary cards row
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _summaryCard('💪', 'Workouts', '18', 'this month',
                          FTColors.blue),
                      _summaryCard('🔥', 'Streak', '8 days', 'best: 14',
                          const Color(0xFFEF4444)),
                      _summaryCard('⚡', 'Calories', '3,240', 'burned',
                          FTColors.yellow),
                      _summaryCard('⏱️', 'Hours', '12.5h', 'active',
                          const Color(0xFF22C55E)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Tabs
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  height: 46,
                  decoration: BoxDecoration(
                    color: FTColors.navyCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: FTColors.navyBorder),
                  ),
                  child: TabBar(
                    controller: _tabCtrl,
                    indicator: BoxDecoration(
                      gradient: FTColors.blueGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    labelStyle: GoogleFonts.poppins(
                        fontSize: 12, fontWeight: FontWeight.w700),
                    unselectedLabelStyle: GoogleFonts.poppins(
                        fontSize: 12, fontWeight: FontWeight.w500),
                    labelColor: Colors.white,
                    unselectedLabelColor: FTColors.textSecondary,
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'Body'),
                      Tab(text: 'Badges'),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: TabBarView(
                    controller: _tabCtrl,
                    children: [
                      _buildOverview(),
                      _buildBody(),
                      _buildBadges(),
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

  Widget _buildBg() {
    return Container(
      decoration: const BoxDecoration(gradient: FTColors.navyGradient),
      child: Stack(children: [
        Positioned(
          top: -80,
          right: -60,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [
                FTColors.blue.withOpacity(0.1),
                Colors.transparent,
              ]),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _summaryCard(
      String emoji, String label, String value, String sub, Color color) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.25), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
                color: FTColors.textPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w600),
          ),
          Text(
            sub,
            style: GoogleFonts.inter(
                color: FTColors.textMuted, fontSize: 10),
          ),
        ],
      ),
    );
  }

  // ── Overview Tab ─────────────────────────────────────────────────────────────
  Widget _buildOverview() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Weekly Activity Chart (Custom bar chart)
          _sectionCard(
            title: 'Weekly Activity',
            subtitle: 'Last 7 days',
            icon: Icons.bar_chart_rounded,
            child: Column(
              children: [
                const SizedBox(height: 8),
                _buildBarChart(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                      .map((d) => Text(d,
                          style: GoogleFonts.inter(
                              color: FTColors.textMuted, fontSize: 11)))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Strength Progress
          _sectionCard(
            title: 'Strength Gains',
            subtitle: 'This week',
            icon: Icons.trending_up_rounded,
            child: Column(
              children: [
                _strengthRow('Bench Press', 80, 100, const Color(0xFF3B82F6)),
                _strengthRow('Squat', 100, 140, const Color(0xFF22C55E)),
                _strengthRow('Deadlift', 120, 160, FTColors.yellow),
                _strengthRow('OHP', 50, 80, const Color(0xFFEF4444)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Goals
          _sectionCard(
            title: 'Monthly Goals',
            subtitle: '85% complete',
            icon: Icons.flag_rounded,
            child: Column(
              children: [
                _goalRow('Workouts', 18, 20, FTColors.blue),
                _goalRow('Calories Burned', 3240, 4000, const Color(0xFFEF4444)),
                _goalRow('Active Hours', 12, 16, const Color(0xFF22C55E)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    final data = [0.6, 0.9, 0.4, 1.0, 0.7, 0.3, 0.8];
    return SizedBox(
      height: 80,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.asMap().entries.map((e) {
          final isToday = e.key == 4;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Container(
                height: e.value * 80,
                decoration: BoxDecoration(
                  gradient: isToday
                      ? FTColors.blueGradient
                      : LinearGradient(
                          colors: [
                            FTColors.blue.withOpacity(0.4),
                            FTColors.blue.withOpacity(0.2),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _strengthRow(
      String lift, double current, double target, Color color) {
    final pct = current / target;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(lift,
                  style: GoogleFonts.inter(
                      color: FTColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              Text('${current.toInt()} / ${target.toInt()} kg',
                  style: GoogleFonts.inter(
                      color: color, fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 6),
          Stack(
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              FractionallySizedBox(
                widthFactor: pct.clamp(0, 1),
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _goalRow(String label, num done, num total, Color color) {
    final pct = done / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: GoogleFonts.inter(
                      color: FTColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500)),
              Text('${(pct * 100).round()}%',
                  style: GoogleFonts.inter(
                      color: color, fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 6),
          Stack(
            children: [
              Container(
                  height: 8,
                  decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(4))),
              FractionallySizedBox(
                widthFactor: pct.clamp(0, 1),
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: FTColors.navyCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: FTColors.navyBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: FTColors.blue, size: 18),
              const SizedBox(width: 8),
              Text(title,
                  style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              Text(subtitle,
                  style: GoogleFonts.inter(
                      color: FTColors.textMuted, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  // ── Body Tab ─────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    final metrics = [
      {'label': 'Weight', 'value': '74.2 kg', 'change': '-0.3 kg', 'up': false},
      {'label': 'Body Fat', 'value': '16.5%', 'change': '-0.2%', 'up': false},
      {'label': 'Muscle Mass', 'value': '42.5 kg', 'change': '+0.5 kg', 'up': true},
      {'label': 'BMI', 'value': '23.2', 'change': '+0.1', 'up': true},
      {'label': 'Chest', 'value': '102 cm', 'change': '+1 cm', 'up': true},
      {'label': 'Waist', 'value': '82 cm', 'change': '-1 cm', 'up': false},
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // BMI card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  FTColors.blue.withOpacity(0.25),
                  FTColors.blueDark.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: FTColors.blue.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('BMI Score',
                          style: GoogleFonts.inter(
                              color: FTColors.textSecondary, fontSize: 13)),
                      const SizedBox(height: 4),
                      Text('23.2',
                          style: GoogleFonts.poppins(
                              color: FTColors.textPrimary,
                              fontSize: 42,
                              fontWeight: FontWeight.w900)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF22C55E).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('Normal Range ✅',
                            style: GoogleFonts.inter(
                                color: const Color(0xFF22C55E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: 0.52,
                        strokeWidth: 10,
                        backgroundColor: FTColors.navyBorder,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            FTColors.blue),
                      ),
                      Text('52%',
                          style: GoogleFonts.poppins(
                              color: FTColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Metrics grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: metrics.length,
            itemBuilder: (context, i) {
              final m = metrics[i];
              final up = m['up'] as bool;
              final changeColor =
                  up ? const Color(0xFF22C55E) : const Color(0xFFEF4444);
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: FTColors.navyCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: FTColors.navyBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m['label'] as String,
                        style: GoogleFonts.inter(
                            color: FTColors.textSecondary, fontSize: 12)),
                    const Spacer(),
                    Text(m['value'] as String,
                        style: GoogleFonts.poppins(
                            color: FTColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w800)),
                    Row(
                      children: [
                        Icon(
                            up
                                ? Icons.arrow_upward_rounded
                                : Icons.arrow_downward_rounded,
                            color: changeColor,
                            size: 12),
                        Text(m['change'] as String,
                            style: GoogleFonts.inter(
                                color: changeColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Badges Tab ────────────────────────────────────────────────────────────────
  Widget _buildBadges() {
    final badges = [
      {
        'emoji': '🔥',
        'title': '7-Day Streak',
        'desc': 'Trained 7 days in a row',
        'earned': true,
        'color': const Color(0xFFEF4444),
      },
      {
        'emoji': '💪',
        'title': 'Iron Fist',
        'desc': 'Bench pressed 100kg',
        'earned': true,
        'color': FTColors.blue,
      },
      {
        'emoji': '🏃',
        'title': 'Marathon Mind',
        'desc': 'Run 50km total',
        'earned': false,
        'color': const Color(0xFF22C55E),
      },
      {
        'emoji': '🥗',
        'title': 'Clean Eater',
        'desc': 'Logged meals 14 days',
        'earned': true,
        'color': const Color(0xFF22C55E),
      },
      {
        'emoji': '⚡',
        'title': 'Power Surge',
        'desc': 'Complete 20 workouts',
        'earned': false,
        'color': FTColors.yellow,
      },
      {
        'emoji': '🏆',
        'title': 'Champion',
        'desc': 'Top 10% of members',
        'earned': false,
        'color': FTColors.yellow,
      },
    ];
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: badges.length,
      itemBuilder: (context, i) {
        final b = badges[i];
        final earned = b['earned'] as bool;
        final color = b['color'] as Color;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: earned
                ? color.withOpacity(0.1)
                : FTColors.navyCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: earned ? color.withOpacity(0.4) : FTColors.navyBorder,
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                b['emoji'] as String,
                style: TextStyle(
                  fontSize: 36,
                  color: earned ? null : Colors.white24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                b['title'] as String,
                style: GoogleFonts.poppins(
                  color: earned ? FTColors.textPrimary : FTColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                b['desc'] as String,
                style: GoogleFonts.inter(
                  color: FTColors.textMuted,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
              ),
              if (earned) ...[
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'EARNED ✓',
                    style: GoogleFonts.inter(
                        color: color,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
