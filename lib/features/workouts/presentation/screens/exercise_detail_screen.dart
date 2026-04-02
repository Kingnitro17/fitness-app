import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

import '../../../../core/theme/gym_theme.dart';
import '../../../../core/theme/glassmorphism.dart';
import '../../../../shared/widgets/glass_widgets.dart';

/// Exercise Detail Screen - Full exercise information with video
/// Features: Video player placeholder, muscle map, instructions, glass UI

class ExerciseDetailScreen extends StatefulWidget {
  final Map<String, dynamic> exercise;

  const ExerciseDetailScreen({
    super.key,
    required this.exercise,
  });

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final exercise = widget.exercise;

    return Scaffold(
      backgroundColor: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Glass App Bar
            SliverToBoxAdapter(
              child: _buildGlassAppBar(isDark, exercise),
            ),

            // Video Player Area
            SliverToBoxAdapter(
              child: _buildVideoPlayer(isDark, exercise),
            ),

            // Tab Bar
            SliverToBoxAdapter(
              child: _buildTabBar(isDark),
            ),

            // Tab Content
            SliverFillRemaining(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildInstructionsTab(isDark, exercise),
                  _buildMusclesTab(isDark, exercise),
                  _buildTipsTab(isDark, exercise),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(isDark, exercise),
    );
  }

  Widget _buildGlassAppBar(bool isDark, Map<String, dynamic> exercise) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            (isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary).withOpacity(0.9),
            (isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary).withOpacity(0.7),
          ],
        ),
      ),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Row(
            children: [
              IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise['name'] ?? 'Exercise',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${exercise['muscleGroup'] ?? 'Full Body'} • ${exercise['difficulty'] ?? 'Intermediate'}',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? GymColors.red : (isDark ? GymColors.darkTextPrimary : GymColors.textPrimary),
                ),
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(bool isDark, Map<String, dynamic> exercise) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            GymColors.primary.withOpacity(0.3),
            GymColors.secondary.withOpacity(0.2),
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background Image/Gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    (isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary).withOpacity(0.5),
                    (isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary).withOpacity(0.8),
                  ],
                ),
              ),
            ),

            // Play Button
            Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: GymColors.primaryGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: GymColors.primary.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: GymColors.dark,
                  size: 36,
                ),
              ),
            ),

            // Duration Badge
            Positioned(
              bottom: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: GymColors.dark.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.timer,
                      color: Colors.white,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      exercise['duration'] ?? '0:45',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Glass Border
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: GymColors.primary.withOpacity(0.3),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: (isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary).withOpacity(0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: GymColors.primaryGradient,
          borderRadius: BorderRadius.circular(30),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: GymColors.dark,
        unselectedLabelColor: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
        labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
        tabs: const [
          Tab(text: 'Instructions'),
          Tab(text: 'Muscles'),
          Tab(text: 'Tips'),
        ],
      ),
    );
  }

  Widget _buildInstructionsTab(bool isDark, Map<String, dynamic> exercise) {
    final instructions = exercise['instructions'] ?? [
      'Stand with feet shoulder-width apart',
      'Keep your core engaged throughout the movement',
      'Lower your body by bending at the knees and hips',
      'Push through your heels to return to starting position',
      'Repeat for the desired number of repetitions',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard(
                icon: Icons.fitness_center,
                value: exercise['sets']?.toString() ?? '3',
                label: 'Sets',
                isDark: isDark,
              ),
              _buildStatCard(
                icon: Icons.repeat,
                value: exercise['reps']?.toString() ?? '10-12',
                label: 'Reps',
                isDark: isDark,
              ),
              _buildStatCard(
                icon: Icons.timer,
                value: exercise['rest']?.toString() ?? '60s',
                label: 'Rest',
                isDark: isDark,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Instructions List
          Text(
            'Step-by-Step Guide',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          ...List.generate(instructions.length, (index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: Glassmorphism.glassContainer(isDark: isDark),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: GymColors.primaryGradient,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: GymColors.dark,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      instructions[index],
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.5,
                        color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMusclesTab(bool isDark, Map<String, dynamic> exercise) {
    final primaryMuscles = exercise['primaryMuscles'] ?? ['Quadriceps', 'Glutes', 'Core'];
    final secondaryMuscles = exercise['secondaryMuscles'] ?? ['Hamstrings', 'Calves'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Muscle Diagram Placeholder
          Container(
            height: 280,
            decoration: Glassmorphism.glassWithGoldBorder(isDark: isDark),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.accessibility_new,
                    size: 80,
                    color: GymColors.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Muscle Map',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Interactive visualization coming soon',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Primary Muscles
          Text(
            'Primary Muscles',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: primaryMuscles.map<Widget>((muscle) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: GymColors.primaryGradient.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: GymColors.primary.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  muscle,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    color: GymColors.primary,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // Secondary Muscles
          Text(
            'Secondary Muscles',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: secondaryMuscles.map<Widget>((muscle) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: (isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: (isDark ? GymColors.darkTextSecondary : GymColors.textSecondary).withOpacity(0.3),
                  ),
                ),
                child: Text(
                  muscle,
                  style: GoogleFonts.inter(
                    color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsTab(bool isDark, Map<String, dynamic> exercise) {
    final tips = exercise['tips'] ?? [
      'Keep your back straight throughout the movement',
      'Breathe in on the way down, out on the way up',
      'Don\'t let your knees cave inward',
      'Start with lighter weight to perfect form',
      'Use a spotter when lifting heavy',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pro Tips',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          ...tips.map<Widget>((tip) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: Glassmorphism.glassContainer(
                isDark: isDark,
                borderOpacity: 0.15,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: GymColors.secondary.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lightbulb,
                      color: GymColors.secondary,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      tip,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.5,
                        color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),

          const SizedBox(height: 24),

          // Common Mistakes
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  GymColors.red.withOpacity(0.1),
                  GymColors.red.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: GymColors.red.withOpacity(0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning_amber, color: GymColors.red),
                    const SizedBox(width: 8),
                    Text(
                      'Common Mistakes to Avoid',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: GymColors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '• Rounding your back\n'
                  '• Letting knees cave inward\n'
                  '• Not going deep enough\n'
                  '• Lifting too heavy too soon',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    height: 1.8,
                    color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: Glassmorphism.glassContainer(isDark: isDark),
      child: Column(
        children: [
          Icon(icon, color: GymColors.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAction(bool isDark, Map<String, dynamic> exercise) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            (isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary).withOpacity(0.95),
            (isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary).withOpacity(0.7),
          ],
        ),
      ),
      child: SafeArea(
        top: false,
        child: GlassButton(
          text: 'Add to Workout',
          icon: Icons.add_circle,
          onPressed: () {
            // Add to workout logic
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Added ${exercise['name']} to your workout!',
                  style: GoogleFonts.inter(),
                ),
                backgroundColor: GymColors.primary,
              ),
            );
          },
        ),
      ),
    );
  }
}

// Extension for gradient opacity
extension GradientOpacity on LinearGradient {
  LinearGradient withOpacity(double opacity) {
    return LinearGradient(
      colors: colors.map((c) => c.withOpacity(opacity)).toList(),
      begin: begin,
      end: end,
    );
  }
}
