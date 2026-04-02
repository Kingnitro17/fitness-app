import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/ft_colors.dart';
import '../../../../shared/widgets/ft_app_bar.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  String _selectedCategory = 'All';

  final _categories = ['All', 'Chest', 'Back', 'Legs', 'Arms', 'Core', 'HIIT'];

  final _plans = [
    {
      'title': 'Upper Body Power',
      'desc': 'Bench, Rows, OHP, Pull-ups',
      'duration': '45 min',
      'difficulty': 'Intermediate',
      'calories': '380',
      'color': FTColors.blue,
      'icon': Icons.fitness_center_rounded,
      'tags': ['Chest', 'Back', 'Arms'],
    },
    {
      'title': 'Leg Day Destroyer',
      'desc': 'Squat, Deadlift, Lunges, Calves',
      'duration': '55 min',
      'difficulty': 'Advanced',
      'calories': '480',
      'color': Color(0xFF22C55E),
      'icon': Icons.directions_run_rounded,
      'tags': ['Legs'],
    },
    {
      'title': 'HIIT Fat Burner',
      'desc': 'Burpees, Mountain Climbers, Sprints',
      'duration': '25 min',
      'difficulty': 'Intermediate',
      'calories': '350',
      'color': Color(0xFFEF4444),
      'icon': Icons.local_fire_department_rounded,
      'tags': ['HIIT', 'Core'],
    },
    {
      'title': 'Core & Abs Blast',
      'desc': 'Plank, V-sits, Dragon flags',
      'duration': '30 min',
      'difficulty': 'Beginner',
      'calories': '200',
      'color': Color(0xFFF59E0B),
      'icon': Icons.self_improvement_rounded,
      'tags': ['Core'],
    },
    {
      'title': 'Pull Day Classic',
      'desc': 'Deadlift, Pull-ups, Rows, Curls',
      'duration': '50 min',
      'difficulty': 'Intermediate',
      'calories': '400',
      'color': Color(0xFF8B5CF6),
      'icon': Icons.sports_gymnastics_rounded,
      'tags': ['Back', 'Arms'],
    },
    {
      'title': 'Arms & Shoulders',
      'desc': 'Curls, Tricep dips, Lateral raises',
      'duration': '40 min',
      'difficulty': 'Beginner',
      'calories': '280',
      'color': FTColors.yellow,
      'icon': Icons.emoji_people_rounded,
      'tags': ['Arms'],
    },
    {
      'title': 'Chest Specialisation',
      'desc': 'Bench variations, Flyes, Dips',
      'duration': '45 min',
      'difficulty': 'Intermediate',
      'calories': '360',
      'color': Color(0xFF06B6D4),
      'icon': Icons.sports_rounded,
      'tags': ['Chest'],
    },
    {
      'title': 'Full Body Beginner',
      'desc': 'Squat, Push-up, Row, Plank',
      'duration': '35 min',
      'difficulty': 'Beginner',
      'calories': '250',
      'color': Color(0xFFEC4899),
      'icon': Icons.accessibility_new_rounded,
      'tags': ['All', 'Core', 'Legs', 'Chest'],
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedCategory == 'All') {
      return List<Map<String, dynamic>>.from(_plans);
    }
    return _plans
        .where((p) => (p['tags'] as List).contains(_selectedCategory))
        .toList()
        .cast<Map<String, dynamic>>();
  }

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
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
                  title: 'Workouts',
                  actions: [
                    FTCircleIconBtn(
                      icon: Icons.auto_awesome_rounded,
                      onTap: () => context.go('/workout-generator'),
                      borderColor: FTColors.yellow.withOpacity(0.5),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                const SizedBox(height: 8),

                // Tab Bar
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
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: FTColors.textSecondary,
                    tabs: const [
                      Tab(text: 'Library'),
                      Tab(text: 'My Plans'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Category chips
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _categories.length,
                    itemBuilder: (context, i) {
                      final cat = _categories[i];
                      final selected = cat == _selectedCategory;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedCategory = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected
                                ? FTColors.blue
                                : FTColors.navyCard,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selected
                                  ? FTColors.blue
                                  : FTColors.navyBorder,
                            ),
                          ),
                          child: Text(
                            cat,
                            style: GoogleFonts.inter(
                              color: selected
                                  ? Colors.white
                                  : FTColors.textSecondary,
                              fontSize: 13,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),

                Expanded(
                  child: TabBarView(
                    controller: _tabCtrl,
                    children: [
                      _buildLibrary(),
                      _buildMyPlans(),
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
      child: Positioned(
        top: -60,
        right: -40,
        child: Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                FTColors.blue.withOpacity(0.1),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLibrary() {
    final items = _filtered;
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      physics: const BouncingScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, i) => _buildWorkoutCard(items[i], i),
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> w, int i) {
    final color = w['color'] as Color;
    final diff = w['difficulty'] as String;
    final diffColor = diff == 'Beginner'
        ? const Color(0xFF22C55E)
        : diff == 'Intermediate'
            ? FTColors.yellow
            : const Color(0xFFEF4444);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: FTColors.navyCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: FTColors.navyBorder),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: color.withOpacity(0.3), width: 1.5),
                  ),
                  child: Icon(w['icon'] as IconData, color: color, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              w['title'] as String,
                              style: GoogleFonts.poppins(
                                color: FTColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: diffColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              diff,
                              style: GoogleFonts.inter(
                                color: diffColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        w['desc'] as String,
                        style: GoogleFonts.inter(
                          color: FTColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _infoChip(
                              Icons.timer_rounded, w['duration'] as String),
                          const SizedBox(width: 8),
                          _infoChip(Icons.local_fire_department_rounded,
                              '${w['calories']} kcal'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: FTColors.blueGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded,
                      color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: FTColors.textMuted, size: 12),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.inter(
              color: FTColors.textMuted, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildMyPlans() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: FTColors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: FTColors.blue.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(Icons.auto_awesome_rounded,
                color: FTColors.blue, size: 36),
          ),
          const SizedBox(height: 20),
          Text(
            'Build Your Plan',
            style: GoogleFonts.poppins(
              color: FTColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Use the AI generator to create\na programme tailored to you.',
            style: GoogleFonts.inter(
              color: FTColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          GestureDetector(
            onTap: () => context.go('/workout-generator'),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                gradient: FTColors.blueGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: FTColors.blue.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome_rounded,
                      color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    'Generate with AI',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
