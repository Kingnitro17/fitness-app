import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

import '../../../../core/theme/gym_theme.dart';
import '../../../../core/theme/glassmorphism.dart';
import '../../../../shared/widgets/glass_widgets.dart';

/// Workout Complete Screen - Celebration and stats summary
/// Features: Confetti, stats cards, share button, glass UI

class WorkoutCompleteScreen extends StatefulWidget {
  final String workoutName;
  final int duration;
  final int caloriesBurned;
  final int exercisesCompleted;

  const WorkoutCompleteScreen({
    super.key,
    required this.workoutName,
    required this.duration,
    required this.caloriesBurned,
    required this.exercisesCompleted,
  });

  @override
  State<WorkoutCompleteScreen> createState() => _WorkoutCompleteScreenState();
}

class _WorkoutCompleteScreenState extends State<WorkoutCompleteScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 5),
    );
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Start animations
    Future.delayed(const Duration(milliseconds: 300), () {
      _confettiController.play();
      _scaleController.forward();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours}h ${mins}m';
    } else if (mins > 0) {
      return '${mins}m ${secs}s';
    } else {
      return '${secs}s';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      body: Stack(
        children: [
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              particleDrag: 0.05,
              emissionFrequency: 0.05,
              numberOfParticles: 100,
              gravity: 0.2,
              colors: [
                GymColors.primary,
                GymColors.secondary,
                GymColors.blue,
                GymColors.red,
                Colors.white,
                GymColors.green,
              ],
            ),
          ),

          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topCenter,
                radius: 1.5,
                colors: [
                  GymColors.primary.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(isDark),

                // Trophy Animation
                Expanded(
                  child: _buildTrophySection(isDark),
                ),

                // Stats Cards
                _buildStatsSection(isDark),

                // Action Buttons
                _buildActionButtons(isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: Icon(
              Icons.close,
              color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
            ),
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ],
      ),
    );
  }

  Widget _buildTrophySection(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Animated Trophy
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              gradient: GymColors.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: GymColors.primary.withOpacity(0.5),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: const Icon(
              Icons.emoji_events,
              color: GymColors.dark,
              size: 70,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Workout Complete Text
        Text(
          'Workout Complete!',
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
          ),
        ),

        const SizedBox(height: 8),

        // Workout Name
        Text(
          widget.workoutName,
          style: GoogleFonts.inter(
            fontSize: 18,
            color: GymColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 16),

        // Achievement Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                GymColors.secondary.withOpacity(0.3),
                GymColors.primary.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: GymColors.primary.withOpacity(0.4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.local_fire_department,
                color: GymColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                '🔥 ${math.Random().nextInt(5) + 3} Day Streak!',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  color: GymColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              icon: Icons.timer,
              value: _formatDuration(widget.duration),
              label: 'Duration',
              color: GymColors.blue,
              isDark: isDark,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              icon: Icons.local_fire_department,
              value: '${widget.caloriesBurned}',
              label: 'Calories',
              color: GymColors.red,
              isDark: isDark,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              icon: Icons.fitness_center,
              value: '${widget.exercisesCompleted}',
              label: 'Exercises',
              color: GymColors.green,
              isDark: isDark,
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
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      decoration: Glassmorphism.glassContainer(
        isDark: isDark,
        borderRadius: 20,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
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

  Widget _buildActionButtons(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            // Share Button
            GlassButton(
              text: 'Share Results',
              icon: Icons.share,
              onPressed: () {
                // Share functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Sharing your awesome workout! 💪',
                      style: GoogleFonts.inter(),
                    ),
                    backgroundColor: GymColors.primary,
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            // Back to Home
            GlassButton(
              text: 'Back to Home',
              isSecondary: true,
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ],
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
