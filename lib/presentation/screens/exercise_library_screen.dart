import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/theme/gym_theme.dart';

/// Exercise Library Screen with search and filter
class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  State<ExerciseLibraryScreen> createState() => _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  String searchQuery = '';
  String selectedMuscleGroup = 'All';
  String selectedEquipment = 'All';

  final List<String> muscleGroups = [
    'All', 'Chest', 'Back', 'Shoulders', 'Arms', 'Legs', 'Core', 'Cardio'
  ];

  final List<String> equipmentTypes = [
    'All', 'Barbell', 'Dumbbell', 'Machine', 'Bodyweight', 'Cable', 'Kettlebell'
  ];

  final List<Map<String, dynamic>> exercises = [
    {
      'name': 'Barbell Bench Press',
      'muscleGroup': 'Chest',
      'equipment': 'Barbell',
      'difficulty': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=400',
      'description': 'Lie on a flat bench and press the barbell up from your chest.',
      'sets': '3-4',
      'reps': '8-12',
    },
    {
      'name': 'Deadlift',
      'muscleGroup': 'Back',
      'equipment': 'Barbell',
      'difficulty': 'Advanced',
      'image': 'https://images.unsplash.com/photo-1603287681836-b174ce5074c2?w=400',
      'description': 'Lift a loaded barbell off the ground to hip level.',
      'sets': '3-4',
      'reps': '5-8',
    },
    {
      'name': 'Dumbbell Shoulder Press',
      'muscleGroup': 'Shoulders',
      'equipment': 'Dumbbell',
      'difficulty': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1581009146145-b5ef050c149a?w=400',
      'description': 'Press dumbbells overhead from shoulder height.',
      'sets': '3',
      'reps': '10-12',
    },
    {
      'name': 'Squats',
      'muscleGroup': 'Legs',
      'equipment': 'Barbell',
      'difficulty': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1574680096145-d05b474e2155?w=400',
      'description': 'Lower your hips back and down with a barbell on your shoulders.',
      'sets': '3-4',
      'reps': '8-12',
    },
    {
      'name': 'Push-ups',
      'muscleGroup': 'Chest',
      'equipment': 'Bodyweight',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1598971639058-211a74a96e12?w=400',
      'description': 'Lower and raise your body using your arms.',
      'sets': '3',
      'reps': '12-20',
    },
    {
      'name': 'Pull-ups',
      'muscleGroup': 'Back',
      'equipment': 'Bodyweight',
      'difficulty': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1598971639058-211a74a96e12?w=400',
      'description': 'Pull your body up to a bar using your back and arms.',
      'sets': '3',
      'reps': '6-12',
    },
    {
      'name': 'Bicep Curls',
      'muscleGroup': 'Arms',
      'equipment': 'Dumbbell',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1581009146145-b5ef050c149a?w=400',
      'description': 'Curl dumbbells up by contracting your biceps.',
      'sets': '3',
      'reps': '12-15',
    },
    {
      'name': 'Plank',
      'muscleGroup': 'Core',
      'equipment': 'Bodyweight',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1566241440091-ec10de8db2e1?w=400',
      'description': 'Hold a push-up position while keeping your core tight.',
      'sets': '3',
      'reps': '30-60s',
    },
    {
      'name': 'Leg Press',
      'muscleGroup': 'Legs',
      'equipment': 'Machine',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400',
      'description': 'Push weight away using your legs on a machine.',
      'sets': '3',
      'reps': '12-15',
    },
    {
      'name': 'Lat Pulldown',
      'muscleGroup': 'Back',
      'equipment': 'Cable',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1603287681836-b174ce5074c2?w=400',
      'description': 'Pull the bar down to your chest using your lats.',
      'sets': '3',
      'reps': '10-12',
    },
    {
      'name': 'Kettlebell Swings',
      'muscleGroup': 'Core',
      'equipment': 'Kettlebell',
      'difficulty': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1517963879466-e1b54ebd60fa?w=400',
      'description': 'Swing a kettlebell using hip hinge movement.',
      'sets': '3',
      'reps': '15-20',
    },
    {
      'name': 'Running',
      'muscleGroup': 'Cardio',
      'equipment': 'Bodyweight',
      'difficulty': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=400',
      'description': 'Continuous running for cardiovascular endurance.',
      'sets': '1',
      'reps': '20-30min',
    },
  ];

  List<Map<String, dynamic>> get filteredExercises {
    return exercises.where((exercise) {
      final matchesSearch = searchQuery.isEmpty ||
          exercise['name'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          exercise['muscleGroup'].toLowerCase().contains(searchQuery.toLowerCase());
      final matchesMuscle = selectedMuscleGroup == 'All' ||
          exercise['muscleGroup'] == selectedMuscleGroup;
      final matchesEquipment = selectedEquipment == 'All' ||
          exercise['equipment'] == selectedEquipment;
      return matchesSearch && matchesMuscle && matchesEquipment;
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
                    'Exercise Library',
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
                    'Browse our collection of ${exercises.length}+ exercises',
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

            // Search Bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
                borderRadius: BorderRadius.circular(GymRadius.radiusMd),
              ),
              child: TextField(
                onChanged: (value) => setState(() => searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search exercises...',
                  hintStyle: GoogleFonts.poppins(
                    color: isDark 
                      ? GymColors.darkTextSecondary 
                      : GymColors.textSecondary,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: isDark 
                      ? GymColors.darkTextSecondary 
                      : GymColors.textSecondary,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20, 
                    vertical: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Filter Chips
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Muscle Group',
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
                      children: muscleGroups.map((group) {
                        final isSelected = group == selectedMuscleGroup;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedMuscleGroup = group);
                            },
                            label: Text(group),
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
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Equipment Filter
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Equipment',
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
                      children: equipmentTypes.map((equipment) {
                        final isSelected = equipment == selectedEquipment;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedEquipment = equipment);
                            },
                            label: Text(equipment),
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

            // Exercise Grid
            Expanded(
              child: filteredExercises.isEmpty
                ? _buildEmptyState(isDark)
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: filteredExercises.length,
                    itemBuilder: (context, index) {
                      return _buildExerciseCard(filteredExercises[index], isDark);
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: isDark 
              ? GymColors.darkTextSecondary 
              : GymColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No exercises found',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isDark 
                ? GymColors.darkTextSecondary 
                : GymColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(Map<String, dynamic> exercise, bool isDark) {
    return GestureDetector(
      onTap: () => _showExerciseDetails(exercise),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
          boxShadow: GymShadows.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(GymRadius.radiusMd),
              ),
              child: Image.network(
                exercise['image'],
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Shimmer.fromColors(
                    baseColor: isDark 
                      ? GymColors.darkBgPrimary 
                      : GymColors.bgSecondary,
                    highlightColor: isDark 
                      ? GymColors.darkBgSecondary 
                      : GymColors.bgPrimary,
                    child: Container(
                      height: 120,
                      color: GymColors.bgSecondary,
                    ),
                  );
                },
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Difficulty Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8, 
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(
                        exercise['difficulty'],
                      ).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      exercise['difficulty'],
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: _getDifficultyColor(exercise['difficulty']),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Exercise Name
                  Text(
                    exercise['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Muscle Group
                  Text(
                    exercise['muscleGroup'],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: GymColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Sets & Reps
                  Row(
                    children: [
                      Icon(
                        Icons.repeat,
                        size: 14,
                        color: isDark 
                          ? GymColors.darkTextSecondary 
                          : GymColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${exercise['sets']} sets',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.fitness_center,
                        size: 14,
                        color: isDark 
                          ? GymColors.darkTextSecondary 
                          : GymColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        exercise['reps'],
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showExerciseDetails(Map<String, dynamic> exercise) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(GymRadius.radiusLg),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark 
                  ? GymColors.darkTextSecondary 
                  : GymColors.textSecondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Exercise Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(GymRadius.radiusLg),
              ),
              child: Image.network(
                exercise['image'],
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name & Difficulty
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            exercise['name'],
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: isDark 
                                ? GymColors.darkTextPrimary 
                                : GymColors.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12, 
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(
                              exercise['difficulty'],
                            ).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            exercise['difficulty'],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getDifficultyColor(exercise['difficulty']),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Tags
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildTag(exercise['muscleGroup'], GymColors.primary),
                        _buildTag(exercise['equipment'], GymColors.blue),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Description
                    Text(
                      'Description',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark 
                          ? GymColors.darkTextPrimary 
                          : GymColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      exercise['description'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isDark 
                          ? GymColors.darkTextSecondary 
                          : GymColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Sets & Reps
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoCard(
                            'Sets',
                            exercise['sets'],
                            Icons.repeat,
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildInfoCard(
                            'Reps/Duration',
                            exercise['reps'],
                            Icons.timer,
                            isDark,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Add to Workout Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.add),
                        label: Text(
                          'Add to Workout',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    String title, 
    String value, 
    IconData icon, 
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
      ),
      child: Column(
        children: [
          Icon(icon, color: GymColors.primary, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isDark 
                ? GymColors.darkTextSecondary 
                : GymColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
