import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

import '../../../../core/theme/gym_theme.dart';
import '../../../../core/theme/glassmorphism.dart';
import '../../../../shared/widgets/glass_widgets.dart';
import 'workout_complete_screen.dart';

/// Workout Timer Screen - Active workout execution with countdown
/// Features: Exercise timer, rest timer, progress tracking, glass UI

class WorkoutTimerScreen extends StatefulWidget {
  final String workoutName;
  final List<Map<String, dynamic>> exercises;

  const WorkoutTimerScreen({
    super.key,
    required this.workoutName,
    required this.exercises,
  });

  @override
  State<WorkoutTimerScreen> createState() => _WorkoutTimerScreenState();
}

class _WorkoutTimerScreenState extends State<WorkoutTimerScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _breathingController;
  late AnimationController _progressController;

  int _currentExerciseIndex = 0;
  int _currentSet = 1;
  int _totalSets = 3;
  bool _isResting = false;
  bool _isPaused = false;
  bool _isCompleted = false;

  // Timers
  int _exerciseTimeRemaining = 45; // seconds
  int _restTimeRemaining = 60; // seconds
  int _totalWorkoutTime = 0; // total elapsed
  int _caloriesBurned = 0;

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _startWorkout();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _breathingController.dispose();
    _progressController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startWorkout() {
    _startExerciseTimer();
  }

  void _startExerciseTimer() {
    _timer?.cancel();
    setState(() {
      _isResting = false;
      _exerciseTimeRemaining = widget.exercises[_currentExerciseIndex]['duration'] ?? 45;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isPaused) return;

      setState(() {
        if (_exerciseTimeRemaining > 0) {
          _exerciseTimeRemaining--;
          _totalWorkoutTime++;
          _caloriesBurned = (_totalWorkoutTime * 0.15).round();
        } else {
          _timer?.cancel();
          if (_currentSet < _totalSets) {
            _startRestTimer();
          } else {
            _nextExercise();
          }
        }
      });
    });
  }

  void _startRestTimer() {
    _timer?.cancel();
    setState(() {
      _isResting = true;
      _restTimeRemaining = widget.exercises[_currentExerciseIndex]['rest'] ?? 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isPaused) return;

      setState(() {
        if (_restTimeRemaining > 0) {
          _restTimeRemaining--;
          _totalWorkoutTime++;
        } else {
          _timer?.cancel();
          _currentSet++;
          _startExerciseTimer();
        }
      });
    });
  }

  void _nextExercise() {
    if (_currentExerciseIndex < widget.exercises.length - 1) {
      setState(() {
        _currentExerciseIndex++;
        _currentSet = 1;
      });
      _startExerciseTimer();
    } else {
      _completeWorkout();
    }
  }

  void _previousExercise() {
    if (_currentExerciseIndex > 0) {
      setState(() {
        _currentExerciseIndex--;
        _currentSet = 1;
      });
      _startExerciseTimer();
    }
  }

  void _skipExercise() {
    _timer?.cancel();
    _nextExercise();
  }

  void _completeWorkout() {
    _timer?.cancel();
    _confettiController.play();
    setState(() => _isCompleted = true);

    // Navigate to completion screen after delay
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WorkoutCompleteScreen(
              workoutName: widget.workoutName,
              duration: _totalWorkoutTime,
              caloriesBurned: _caloriesBurned,
              exercisesCompleted: widget.exercises.length,
            ),
          ),
        );
      }
    });
  }

  void _togglePause() {
    setState(() => _isPaused = !_isPaused);
  }

  String _formatTime(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  double _getProgress() {
    final totalExercises = widget.exercises.length;
    final completedExercises = _currentExerciseIndex;
    final currentProgress = (_currentSet - 1) / _totalSets;
    return (completedExercises + currentProgress) / totalExercises;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentExercise = widget.exercises[_currentExerciseIndex];

    return Scaffold(
      backgroundColor: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      body: SafeArea(
        child: Stack(
          children: [
            // Confetti for completion
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                particleDrag: 0.05,
                emissionFrequency: 0.05,
                numberOfParticles: 50,
                gravity: 0.2,
                colors: [
                  GymColors.primary,
                  GymColors.secondary,
                  GymColors.blue,
                  GymColors.red,
                  Colors.white,
                ],
              ),
            ),

            Column(
              children: [
                // App Bar with Glass Effect
                _buildGlassAppBar(isDark),

                // Progress Bar
                _buildProgressIndicator(isDark),

                // Main Timer Display
                Expanded(
                  child: _buildTimerDisplay(isDark, currentExercise),
                ),

                // Control Buttons
                _buildControlPanel(isDark),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassAppBar(bool isDark) {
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
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.close,
                      color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                    ),
                    onPressed: () => _showQuitDialog(),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          widget.workoutName,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'Exercise ${_currentExerciseIndex + 1} of ${widget.exercises.length} • Set $_currentSet of $_totalSets',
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
                      _isPaused ? Icons.play_arrow : Icons.pause,
                      color: GymColors.primary,
                    ),
                    onPressed: _togglePause,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          LinearProgressIndicator(
            value: _getProgress(),
            backgroundColor: (isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary).withOpacity(0.5),
            valueColor: AlwaysStoppedAnimation<Color>(GymColors.primary),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(_getProgress() * 100).round()}% Complete',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: GymColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${_formatTime(_totalWorkoutTime)} • $_caloriesBurned kcal',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: isDark ? GymColors.darkTextSecondary : GymColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimerDisplay(bool isDark, Map<String, dynamic> exercise) {
    return Container(
      margin: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Exercise Name
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: Glassmorphism.glassWithGoldBorder(isDark: isDark),
            child: Text(
              exercise['name'] ?? 'Exercise',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 32),

          // Main Timer Circle
          AnimatedBuilder(
            animation: _breathingController,
            builder: (context, child) {
              return Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _isResting
                          ? GymColors.blue.withOpacity(0.3)
                          : GymColors.primary.withOpacity(0.3 + (_breathingController.value * 0.2)),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: _isResting
                          ? LinearGradient(
                              colors: [
                                GymColors.blue.withOpacity(0.2),
                                GymColors.blue.withOpacity(0.1),
                              ],
                            )
                          : GymColors.primaryGradient.withOpacity(0.15),
                      border: Border.all(
                        color: _isResting ? GymColors.blue : GymColors.primary,
                        width: 3,
                      ),
                    ),
                    child: ClipOval(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _isResting ? 'REST' : 'WORK',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: _isResting ? GymColors.blue : GymColors.primary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _formatTime(_isResting ? _restTimeRemaining : _exerciseTimeRemaining),
                                style: GoogleFonts.poppins(
                                  fontSize: 56,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? GymColors.darkTextPrimary : GymColors.textPrimary,
                                ),
                              ),
                              if (_isResting) ...[
                                const SizedBox(height: 4),
                                Text(
                                  'Recover & Breathe',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: GymColors.blue,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // Exercise Details
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDetailCard(
                icon: Icons.repeat,
                value: '$_currentSet/$_totalSets',
                label: 'Sets',
                isDark: isDark,
              ),
              const SizedBox(width: 16),
              _buildDetailCard(
                icon: Icons.fitness_center,
                value: '${exercise['reps'] ?? '10-12'}',
                label: 'Reps',
                isDark: isDark,
              ),
              const SizedBox(width: 16),
              _buildDetailCard(
                icon: Icons.local_fire_department,
                value: '${exercise['weight'] ?? '-'}',
                label: 'kg',
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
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

  Widget _buildControlPanel(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Previous Button
            _buildControlButton(
              icon: Icons.skip_previous,
              onPressed: _previousExercise,
              isDark: isDark,
              isSecondary: true,
            ),

            // Play/Pause Button (Large)
            GestureDetector(
              onTap: _togglePause,
              child: Container(
                width: 80,
                height: 80,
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
                child: Icon(
                  _isPaused ? Icons.play_arrow : Icons.pause,
                  color: GymColors.dark,
                  size: 36,
                ),
              ),
            ),

            // Skip/Next Button
            _buildControlButton(
              icon: _isResting ? Icons.skip_next : Icons.skip_next,
              onPressed: _isResting ? null : _skipExercise,
              isDark: isDark,
              isSecondary: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback? onPressed,
    required bool isDark,
    bool isSecondary = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSecondary
              ? (isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary).withOpacity(0.5)
              : GymColors.primary,
          border: isSecondary
              ? Border.all(
                  color: GymColors.primary.withOpacity(0.3),
                  width: 2,
                )
              : null,
        ),
        child: Icon(
          icon,
          color: isSecondary
              ? (isDark ? GymColors.darkTextPrimary : GymColors.textPrimary)
              : GymColors.dark,
          size: 28,
        ),
      ),
    );
  }

  void _showQuitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: GymColors.darkBgSecondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Quit Workout?',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        content: Text(
          'Your progress will be saved. You\'ve completed ${_currentExerciseIndex + 1} of ${widget.exercises.length} exercises.',
          style: GoogleFonts.inter(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Continue',
              style: GoogleFonts.inter(color: GymColors.primary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(
              'Quit',
              style: GoogleFonts.inter(color: Colors.red),
            ),
          ),
        ],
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
