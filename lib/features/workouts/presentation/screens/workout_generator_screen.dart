import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../../../core/theme/app_colors.dart';

class WorkoutGeneratorScreen extends ConsumerStatefulWidget {
  const WorkoutGeneratorScreen({super.key});

  @override
  ConsumerState<WorkoutGeneratorScreen> createState() => _WorkoutGeneratorScreenState();
}

class _WorkoutGeneratorScreenState extends ConsumerState<WorkoutGeneratorScreen>
    with TickerProviderStateMixin {
  late AnimationController _lottieController;
  late AnimationController _fadeController;
  late YoutubePlayerController _youtubeController;
  
  String _selectedGoal = 'build_muscle';
  String _selectedDuration = '45';
  List<String> _selectedEquipment = [];
  List<String> _selectedMuscleGroups = [];
  bool _isGenerating = false;
  WorkoutPlan? _generatedWorkout;

  final List<String> _goals = [
    'build_muscle',
    'lose_weight',
    'improve_endurance',
    'increase_strength',
    'tone_body',
  ];

  final List<String> _durations = ['30', '45', '60', '90'];
  
  final List<String> _equipmentOptions = [
    'dumbbells',
    'barbell',
    'resistance_bands',
    'bodyweight',
    'kettlebells',
    'cable_machine',
    'treadmill',
    'stationary_bike',
  ];

  final List<String> _muscleGroups = [
    'chest',
    'back',
    'shoulders',
    'biceps',
    'triceps',
    'legs',
    'glutes',
    'core',
    'calves',
  ];

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeController.forward();
    _lottieController.repeat();
    
    _youtubeController = YoutubePlayerController(
      initialVideoId: 'gC_L9qAHVJ8',
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        loop: true,
      ),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _fadeController.dispose();
    _youtubeController.dispose();
    super.dispose();
  }

  void _generateWorkout() {
    setState(() {
      _isGenerating = true;
    });

    // Simulate AI workout generation
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _generatedWorkout = _createWorkoutPlan();
        _isGenerating = false;
      });
    });
  }

  WorkoutPlan _createWorkoutPlan() {
    return WorkoutPlan(
      name: 'Personalized ${_getGoalDisplayName()} Workout',
      duration: int.parse(_selectedDuration),
      estimatedCalories: 250 + (int.parse(_selectedDuration) * 8),
      difficulty: _getDifficultyLevel(),
      exercises: _generateExercises(),
      warmup: _generateWarmup(),
      cooldown: _generateCooldown(),
      tips: _generateTips(),
    );
  }

  List<WorkoutExercise> _generateExercises() {
    // This would normally use AI to generate based on user profile
    return [
      WorkoutExercise(
        name: 'Barbell Bench Press',
        sets: 4,
        reps: '8-10',
        restTime: 90,
        weight: 'Your 70% max',
        muscleGroup: 'chest',
        equipment: 'barbell',
        youtubeId: 'rT7DgCr-3pg',
        instructions: 'Lie on bench, grip bar slightly wider than shoulders, lower to chest, press up explosively.',
      ),
      WorkoutExercise(
        name: 'Pull-ups',
        sets: 3,
        reps: 'Maximum',
        restTime: 120,
        weight: 'Bodyweight',
        muscleGroup: 'back',
        equipment: 'bodyweight',
        youtubeId: 'eGo4IYlbE5g',
        instructions: 'Hang from bar, pull up until chin clears bar, lower slowly.',
      ),
      WorkoutExercise(
        name: 'Shoulder Press',
        sets: 3,
        reps: '10-12',
        restTime: 60,
        weight: 'Moderate dumbbells',
        muscleGroup: 'shoulders',
        equipment: 'dumbbells',
        youtubeId: 'B-aJ1xkCq5M',
        instructions: 'Press dumbbells overhead until arms are fully extended, lower slowly.',
      ),
      WorkoutExercise(
        name: 'Bicep Curls',
        sets: 3,
        reps: '12-15',
        restTime: 60,
        weight: 'Moderate dumbbells',
        muscleGroup: 'biceps',
        equipment: 'dumbbells',
        youtubeId: 'ykJmrZ5v0Oo',
        instructions: 'Curl dumbbells up, squeeze biceps at top, lower slowly.',
      ),
      WorkoutExercise(
        name: 'Squats',
        sets: 4,
        reps: '12-15',
        restTime: 90,
        weight: 'Bodyweight or light weights',
        muscleGroup: 'legs',
        equipment: 'bodyweight',
        youtubeId: 'ultWZb4PL3M',
        instructions: 'Lower until thighs are parallel to ground, keep back straight.',
      ),
    ];
  }

  List<WorkoutExercise> _generateWarmup() {
    return [
      WorkoutExercise(
        name: 'Jumping Jacks',
        sets: 1,
        reps: '60 seconds',
        restTime: 0,
        weight: 'Bodyweight',
        muscleGroup: 'full_body',
        equipment: 'bodyweight',
        youtubeId: 'glmM6_2aIEo',
        instructions: 'Jump while spreading legs and raising arms overhead.',
      ),
      WorkoutExercise(
        name: 'Arm Circles',
        sets: 1,
        reps: '30 seconds each direction',
        restTime: 0,
        weight: 'Bodyweight',
        muscleGroup: 'shoulders',
        equipment: 'bodyweight',
        youtubeId: 'N1-9x5Q2L6E',
        instructions: 'Circle arms forward and backward to warm up shoulders.',
      ),
    ];
  }

  List<WorkoutExercise> _generateCooldown() {
    return [
      WorkoutExercise(
        name: 'Hamstring Stretch',
        sets: 1,
        reps: '30 seconds each leg',
        restTime: 0,
        weight: 'Bodyweight',
        muscleGroup: 'legs',
        equipment: 'bodyweight',
        youtubeId: 'J9NylvYw6aE',
        instructions: 'Sit and reach for toes, hold stretch gently.',
      ),
      WorkoutExercise(
        name: 'Chest Stretch',
        sets: 1,
        reps: '30 seconds',
        restTime: 0,
        weight: 'Bodyweight',
        muscleGroup: 'chest',
        equipment: 'bodyweight',
        youtubeId: 'xW0WVj9xJ3I',
        instructions: 'Clasp hands behind back and gently lift.',
      ),
    ];
  }

  List<String> _generateTips() {
    return [
      '💧 Drink water between sets to stay hydrated',
      '🎯 Focus on proper form over heavy weights',
      '⏱️ Rest periods are crucial for muscle recovery',
      '🔥 Don\'t skip warmup - it prevents injury',
      '📱 Track your progress to see improvements',
    ];
  }

  String _getGoalDisplayName() {
    switch (_selectedGoal) {
      case 'build_muscle':
        return 'Muscle Building';
      case 'lose_weight':
        return 'Fat Loss';
      case 'improve_endurance':
        return 'Endurance';
      case 'increase_strength':
        return 'Strength';
      case 'tone_body':
        return 'Toning';
      default:
        return 'Fitness';
    }
  }

  String _getDifficultyLevel() {
    if (_selectedEquipment.contains('bodyweight')) return 'Beginner';
    if (_selectedDuration == '30') return 'Intermediate';
    return 'Advanced';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        title: Text(
          'AI Workout Generator',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Animation
            if (_generatedWorkout == null)
              Container(
                height: 200,
                child: Lottie.network(
                  'https://assets5.lottiefiles.com/packages/lf20_a2chheio.json',
                  controller: _lottieController,
                ),
              ),
            
            // Generated Workout Display
            if (_generatedWorkout != null)
              _buildGeneratedWorkout(),
            
            if (_generatedWorkout == null) ...[
              // Goal Selection
              _buildSectionTitle('What\'s your goal?'),
              _buildGoalSelection(),
              
              const SizedBox(height: 24),
              
              // Duration Selection
              _buildSectionTitle('Workout Duration'),
              _buildDurationSelection(),
              
              const SizedBox(height: 24),
              
              // Equipment Selection
              _buildSectionTitle('Available Equipment'),
              _buildEquipmentSelection(),
              
              const SizedBox(height: 24),
              
              // Muscle Groups Selection
              _buildSectionTitle('Target Muscle Groups'),
              _buildMuscleGroupSelection(),
              
              const SizedBox(height: 32),
              
              // Generate Button
              _buildGenerateButton(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildGoalSelection() {
    return AnimationLimiter(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 375),
          childAnimationBuilder: (child) => ScaleAnimation(
            child: FadeInAnimation(child: child),
          ),
          children: _goals.map((goal) {
            final isSelected = _selectedGoal == goal;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedGoal = goal;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                        )
                      : LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.05),
                          ],
                        ),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.white.withOpacity(0.2),
                  ),
                ),
                child: Text(
                  _getGoalDisplayName(),
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDurationSelection() {
    return Row(
      children: _durations.map((duration) {
        final isSelected = _selectedDuration == duration;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedDuration = duration;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                      )
                    : LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.1),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : Colors.white.withOpacity(0.2),
                ),
              ),
              child: Text(
                '$duration min',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEquipmentSelection() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _equipmentOptions.map((equipment) {
        final isSelected = _selectedEquipment.contains(equipment);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedEquipment.remove(equipment);
              } else {
                _selectedEquipment.add(equipment);
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    )
                  : LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.05),
                      ],
                    ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : Colors.white.withOpacity(0.2),
              ),
            ),
            child: Text(
              equipment.replaceAll('_', ' ').toUpperCase(),
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMuscleGroupSelection() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _muscleGroups.map((muscle) {
        final isSelected = _selectedMuscleGroups.contains(muscle);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedMuscleGroups.remove(muscle);
              } else {
                _selectedMuscleGroups.add(muscle);
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    )
                  : LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.05),
                      ],
                    ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : Colors.white.withOpacity(0.2),
              ),
            ),
            child: Text(
              muscle.toUpperCase(),
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGenerateButton() {
    return GestureDetector(
      onTap: _isGenerating ? null : _generateWorkout,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: _isGenerating
              ? LinearGradient(
                  colors: [
                    Colors.grey.withOpacity(0.5),
                    Colors.grey.withOpacity(0.3),
                  ],
                )
              : const LinearGradient(
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            if (!_isGenerating)
              BoxShadow(
                color: const Color(0xFF667EEA).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: _isGenerating
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Generating Your Perfect Workout...',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            : Text(
                'Generate AI Workout',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }

  Widget _buildGeneratedWorkout() {
    final workout = _generatedWorkout!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF667EEA).withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Workout Header
          Row(
            children: [
              Expanded(
                child: Text(
                  workout.name,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  workout.difficulty,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Workout Stats
          Row(
            children: [
              _buildStatItem('⏱️', '${workout.duration} min'),
              _buildStatItem('🔥', '${workout.estimatedCalories} cal'),
              _buildStatItem('💪', '${workout.exercises.length} exercises'),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Exercises
          Text(
            'Exercises',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: 16),
          
          ...workout.exercises.map((exercise) => _buildExerciseCard(exercise)),
          
          const SizedBox(height: 24),
          
          // Tips
          Text(
            'Pro Tips',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: 12),
          
          ...workout.tips.map((tip) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Text(
                  '• ',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF667EEA),
                    fontSize: 16,
                  ),
                ),
                Expanded(
                  child: Text(
                    tip,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          )),
          
          const SizedBox(height: 24),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Start workout
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Start Workout',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _generatedWorkout = null;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Text(
                      'Generate New',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String emoji, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseCard(WorkoutExercise exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  exercise.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF667EEA).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  exercise.muscleGroup.toUpperCase(),
                  style: GoogleFonts.inter(
                    color: const Color(0xFF667EEA),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          Row(
            children: [
              _buildExerciseInfo('Sets', '${exercise.sets}'),
              _buildExerciseInfo('Reps', exercise.reps),
              _buildExerciseInfo('Rest', '${exercise.restTime}s'),
              _buildExerciseInfo('Weight', exercise.weight),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // YouTube Video Preview
          if (exercise.youtubeId.isNotEmpty)
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black,
              ),
              child: YoutubePlayer(
                controller: YoutubePlayerController(
                  initialVideoId: exercise.youtubeId,
                  flags: const YoutubePlayerFlags(
                    autoPlay: false,
                    mute: true,
                  ),
                ),
                showVideoProgressIndicator: false,
              ),
            ),
          
          const SizedBox(height: 12),
          
          Text(
            exercise.instructions,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseInfo(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class WorkoutPlan {
  final String name;
  final int duration;
  final int estimatedCalories;
  final String difficulty;
  final List<WorkoutExercise> exercises;
  final List<WorkoutExercise> warmup;
  final List<WorkoutExercise> cooldown;
  final List<String> tips;

  WorkoutPlan({
    required this.name,
    required this.duration,
    required this.estimatedCalories,
    required this.difficulty,
    required this.exercises,
    required this.warmup,
    required this.cooldown,
    required this.tips,
  });
}

class WorkoutExercise {
  final String name;
  final int sets;
  final String reps;
  final int restTime;
  final String weight;
  final String muscleGroup;
  final String equipment;
  final String youtubeId;
  final String instructions;

  WorkoutExercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.restTime,
    required this.weight,
    required this.muscleGroup,
    required this.equipment,
    required this.youtubeId,
    required this.instructions,
  });
}
