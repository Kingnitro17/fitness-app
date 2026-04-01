import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/gym_theme.dart';

/// Workout Plans Screen
class WorkoutPlansScreen extends StatefulWidget {
  const WorkoutPlansScreen({super.key});

  @override
  State<WorkoutPlansScreen> createState() => _WorkoutPlansScreenState();
}

class _WorkoutPlansScreenState extends State<WorkoutPlansScreen> {
  String selectedCategory = 'All';
  String selectedDifficulty = 'All';

  final List<String> categories = ['All', 'Strength', 'Cardio', 'HIIT', 'Yoga', 'Pilates'];
  final List<String> difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];

  final List<Map<String, dynamic>> workouts = [
    {
      'name': 'Full Body Strength',
      'category': 'Strength',
      'difficulty': 'Intermediate',
      'duration': '45 min',
      'calories': 350,
      'image': 'https://images.unsplash.com/photo-1581009146145-b5ef050c149a?w=400',
      'exercises': ['Squats', 'Deadlifts', 'Bench Press', 'Rows'],
    },
    {
      'name': 'HIIT Cardio Blast',
      'category': 'HIIT',
      'difficulty': 'Advanced',
      'duration': '30 min',
      'calories': 400,
      'image': 'https://images.unsplash.com/photo-1601422407692-ec4eeec1d474?w=400',
      'exercises': ['Burpees', 'Mountain Climbers', 'Jump Squats', 'High Knees'],
    },
    {
      'name': 'Morning Yoga Flow',
      'category': 'Yoga',
      'difficulty': 'Beginner',
      'duration': '20 min',
      'calories': 120,
      'image': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400',
      'exercises': ['Sun Salutation', 'Warrior Poses', 'Tree Pose', 'Savasana'],
    },
    {
      'name': 'Core Pilates',
      'category': 'Pilates',
      'difficulty': 'Intermediate',
      'duration': '35 min',
      'calories': 200,
      'image': 'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=400',
      'exercises': ['Planks', 'Crunches', 'Leg Raises', 'Russian Twists'],
    },
    {
      'name': 'Upper Body Power',
      'category': 'Strength',
      'difficulty': 'Advanced',
      'duration': '50 min',
      'calories': 380,
      'image': 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400',
      'exercises': ['Pull-ups', 'Dips', 'Shoulder Press', 'Bicep Curls'],
    },
    {
      'name': 'Low Impact Cardio',
      'category': 'Cardio',
      'difficulty': 'Beginner',
      'duration': '40 min',
      'calories': 280,
      'image': 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=400',
      'exercises': ['Walking', 'Cycling', 'Elliptical', 'Swimming'],
    },
  ];

  List<Map<String, dynamic>> get filteredWorkouts {
    return workouts.where((workout) {
      final categoryMatch = selectedCategory == 'All' || workout['category'] == selectedCategory;
      final difficultyMatch = selectedDifficulty == 'All' || workout['difficulty'] == selectedDifficulty;
      return categoryMatch && difficultyMatch;
    }).toList();
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return GymColors.teal;
      case 'Intermediate':
        return GymColors.mustard;
      case 'Advanced':
        return GymColors.blue;
      default:
        return GymColors.muted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Workout Plans',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose a workout plan that fits your goals',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isDark 
                        ? GymColors.darkTextSecondary 
                        : GymColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Filters
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Category',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: categories.map((category) {
                        final isSelected = category == selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedCategory = category);
                            },
                            label: Text(category),
                            labelStyle: GoogleFonts.poppins(
                              color: isSelected 
                                ? GymColors.dark 
                                : (isDark 
                                  ? GymColors.darkTextPrimary 
                                  : GymColors.textPrimary),
                              fontWeight: isSelected 
                                ? FontWeight.w600 
                                : FontWeight.normal,
                            ),
                            selectedColor: GymColors.primary,
                            backgroundColor: isDark 
                              ? GymColors.darkBgSecondary 
                              : GymColors.bgSecondary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Difficulty',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: difficulties.map((difficulty) {
                        final isSelected = difficulty == selectedDifficulty;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedDifficulty = difficulty);
                            },
                            label: Text(difficulty),
                            labelStyle: GoogleFonts.poppins(
                              color: isSelected 
                                ? GymColors.dark 
                                : (isDark 
                                  ? GymColors.darkTextPrimary 
                                  : GymColors.textPrimary),
                              fontWeight: isSelected 
                                ? FontWeight.w600 
                                : FontWeight.normal,
                            ),
                            selectedColor: GymColors.blue,
                            backgroundColor: isDark 
                              ? GymColors.darkBgSecondary 
                              : GymColors.bgSecondary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Workout List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filteredWorkouts.length,
                itemBuilder: (context, index) {
                  final workout = filteredWorkouts[index];
                  return _buildWorkoutCard(workout, isDark);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              height: 180,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(workout['image']),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      isDark 
                        ? GymColors.darkBgSecondary.withValues(alpha: 0.9)
                        : GymColors.bgSecondary.withValues(alpha: 0.9),
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12, 
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: GymColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            workout['category'],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: GymColors.dark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12, 
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(
                              workout['difficulty'],
                            ).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            workout['difficulty'],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getDifficultyColor(workout['difficulty']),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        size: 16,
                        color: isDark 
                          ? GymColors.darkTextSecondary 
                          : GymColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        workout['duration'],
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Icon(
                        Icons.local_fire_department,
                        size: 16,
                        color: isDark 
                          ? GymColors.darkTextSecondary 
                          : GymColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${workout['calories']} cal',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (workout['exercises'] as List<String>)
                      .map((exercise) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10, 
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark 
                            ? GymColors.darkBgPrimary 
                            : GymColors.bgPrimary,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark 
                              ? GymColors.darkBorderLight 
                              : GymColors.borderLight,
                          ),
                        ),
                        child: Text(
                          exercise,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: isDark 
                              ? GymColors.darkTextSecondary 
                              : GymColors.textSecondary,
                          ),
                        ),
                      )).toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        'Start Workout',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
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
