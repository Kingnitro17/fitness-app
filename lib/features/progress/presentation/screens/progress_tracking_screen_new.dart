import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:lottie/lottie.dart';
import 'dart:math';

import '../../../core/theme/design_tokens.dart';
import '../../../shared/animations/glassmorphism_widgets.dart';

/// Progress Data Models
class BodyMeasurement {
  final DateTime date;
  final double weight;
  final double? bodyFat;
  final double? muscleMass;
  final double? waterWeight;
  final double? bmi;
  final double? bmr;
  final Map<String, double>? circumferences;

  BodyMeasurement({
    required this.date,
    required this.weight,
    this.bodyFat,
    this.muscleMass,
    this.waterWeight,
    this.bmi,
    this.bmr,
    this.circumferences,
  });
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final DateTime? earnedDate;
  final int progress;
  final int maxProgress;
  final bool isEarned;
  final Color color;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.earnedDate,
    this.progress = 0,
    required this.maxProgress,
    this.isEarned = false,
    required this.color,
  });

  double get completionRate => progress / maxProgress;
}

class WorkoutStats {
  final int totalWorkouts;
  final int currentStreak;
  final int longestStreak;
  final int totalMinutes;
  final double totalCalories;
  final int thisWeekWorkouts;
  final int thisMonthWorkouts;

  WorkoutStats({
    required this.totalWorkouts,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalMinutes,
    required this.totalCalories,
    required this.thisWeekWorkouts,
    required this.thisMonthWorkouts,
  });
}

/// Providers
final progressServiceProvider = Provider<ProgressService>((ref) => ProgressService());

final selectedTimeRangeProvider = StateProvider<TimeRange>((ref) => TimeRange.month);

enum TimeRange {
  week('Week'),
  month('Month'),
  quarter('3 Months'),
  year('Year'),
  all('All Time');

  final String displayName;
  const TimeRange(this.displayName);
}

final measurementsProvider = StreamProvider.family<List<BodyMeasurement>, TimeRange>((ref, range) {
  final service = ref.watch(progressServiceProvider);
  return service.getMeasurements(range);
});

final workoutStatsProvider = StreamProvider<WorkoutStats>((ref) {
  final service = ref.watch(progressServiceProvider);
  return service.getWorkoutStats();
});

final achievementsProvider = StreamProvider<List<Achievement>>((ref) {
  final service = ref.watch(progressServiceProvider);
  return service.getAchievements();
});

/// Progress Service
class ProgressService {
  final List<BodyMeasurement> _mockMeasurements = [];
  final Random _random = Random();

  ProgressService() {
    _initializeMockData();
  }

  void _initializeMockData() {
    final now = DateTime.now();
    double baseWeight = 75.0;
    
    // Generate 6 months of weight data
    for (int i = 180; i >= 0; i -= 7) {
      final date = now.subtract(Duration(days: i));
      // Simulate weight loss journey with fluctuations
      final progress = (180 - i) / 180; // 0 to 1
      final trend = -8 * progress; // Lose 8kg over 6 months
      final fluctuation = (_random.nextDouble() - 0.5) * 1.5; // +/- 0.75kg random
      
      final weight = baseWeight + trend + fluctuation;
      final height = 1.75; // meters
      final bmi = weight / (height * height);
      
      _mockMeasurements.add(BodyMeasurement(
        date: date,
        weight: weight,
        bodyFat: 22 - (progress * 5) + (_random.nextDouble() - 0.5) * 1,
        muscleMass: 35 + (progress * 2) + (_random.nextDouble() - 0.5) * 0.5,
        waterWeight: 55 + (_random.nextDouble() - 0.5) * 2,
        bmi: bmi,
        bmr: 1800 + (_random.nextDouble() - 0.5) * 100,
        circumferences: {
          'Chest': 100 - (progress * 3) + (_random.nextDouble() - 0.5) * 1,
          'Waist': 90 - (progress * 8) + (_random.nextDouble() - 0.5) * 1.5,
          'Hips': 95 - (progress * 2) + (_random.nextDouble() - 0.5) * 1,
          'Arms': 35 + (progress * 1) + (_random.nextDouble() - 0.5) * 0.5,
          'Thighs': 55 - (progress * 2) + (_random.nextDouble() - 0.5) * 1,
        },
      ));
    }
  }

  Stream<List<BodyMeasurement>> getMeasurements(TimeRange range) async* {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final now = DateTime.now();
    DateTime cutoff;
    
    switch (range) {
      case TimeRange.week:
        cutoff = now.subtract(const Duration(days: 7));
        break;
      case TimeRange.month:
        cutoff = now.subtract(const Duration(days: 30));
        break;
      case TimeRange.quarter:
        cutoff = now.subtract(const Duration(days: 90));
        break;
      case TimeRange.year:
        cutoff = now.subtract(const Duration(days: 365));
        break;
      case TimeRange.all:
        cutoff = DateTime(2000);
        break;
    }
    
    final filtered = _mockMeasurements.where((m) => m.date.isAfter(cutoff)).toList();
    yield filtered;
  }

  Stream<WorkoutStats> getWorkoutStats() async* {
    await Future.delayed(const Duration(milliseconds: 300));
    
    yield WorkoutStats(
      totalWorkouts: 87,
      currentStreak: 12,
      longestStreak: 21,
      totalMinutes: 5240,
      totalCalories: 45600,
      thisWeekWorkouts: 4,
      thisMonthWorkouts: 16,
    );
  }

  Stream<List<Achievement>> getAchievements() async* {
    await Future.delayed(const Duration(milliseconds: 400));
    
    yield [
      Achievement(
        id: '1',
        title: 'First Steps',
        description: 'Complete your first workout',
        icon: '🏃',
        earnedDate: DateTime.now().subtract(const Duration(days: 180)),
        maxProgress: 1,
        progress: 1,
        isEarned: true,
        color: AppColors.success,
      ),
      Achievement(
        id: '2',
        title: 'Week Warrior',
        description: 'Work out 7 days in a row',
        icon: '🔥',
        earnedDate: DateTime.now().subtract(const Duration(days: 90)),
        maxProgress: 7,
        progress: 7,
        isEarned: true,
        color: AppColors.warning,
      ),
      Achievement(
        id: '3',
        title: 'Century Club',
        description: 'Complete 100 workouts',
        icon: '💯',
        maxProgress: 100,
        progress: 87,
        isEarned: false,
        color: AppColors.primaryStart,
      ),
      Achievement(
        id: '4',
        title: 'Weight Loss Pro',
        description: 'Lose 10kg total',
        icon: '⚖️',
        earnedDate: DateTime.now().subtract(const Duration(days: 30)),
        maxProgress: 10,
        progress: 10,
        isEarned: true,
        color: AppColors.accent,
      ),
      Achievement(
        id: '5',
        title: 'Early Bird',
        description: 'Complete 20 morning workouts',
        icon: '🌅',
        maxProgress: 20,
        progress: 15,
        isEarned: false,
        color: AppColors.warning,
      ),
      Achievement(
        id: '6',
        title: 'Marathoner',
        description: 'Work out for 30 days straight',
        icon: '🏆',
        maxProgress: 30,
        progress: 12,
        isEarned: false,
        color: AppColors.primaryEnd,
      ),
    ];
  }
}

/// Progress Tracking Screen
class ProgressTrackingScreen extends ConsumerStatefulWidget {
  const ProgressTrackingScreen({super.key});

  @override
  ConsumerState<ProgressTrackingScreen> createState() => _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends ConsumerState<ProgressTrackingScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _chartController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _chartController = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _tabController.addListener(() {
      if (_tabController.index == 0) {
        _chartController.forward(from: 0);
      }
    });
    _chartController.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isDark),
            
            // Tab Bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkElevated : AppColors.lightElevated,
                borderRadius: BorderRadius.circular(AppRadius.circular),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppRadius.circular),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
                tabs: const [
                  Tab(text: 'Weight'),
                  Tab(text: 'Stats'),
                  Tab(text: 'Achievements'),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildWeightTab(isDark),
                  _buildStatsTab(isDark),
                  _buildAchievementsTab(isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Progress Tracking',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.headlineSmall,
              fontWeight: AppTypography.weightBold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Track your fitness journey',
            style: GoogleFonts.inter(
              fontSize: AppTypography.bodyMedium,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightTab(bool isDark) {
    final timeRange = ref.watch(selectedTimeRangeProvider);
    final measurementsAsync = ref.watch(measurementsProvider(timeRange));
    
    return Column(
      children: [
        // Time Range Selector
        _buildTimeRangeSelector(timeRange, isDark),
        
        // Chart
        Expanded(
          child: measurementsAsync.when(
            data: (measurements) => _buildWeightChart(measurements, isDark),
            loading: () => _buildChartLoading(isDark),
            error: (error, stack) => _buildChartError(error, isDark),
          ),
        ),
        
        // Current Stats
        measurementsAsync.when(
          data: (measurements) => measurements.isNotEmpty 
            ? _buildCurrentWeightStats(measurements, isDark)
            : const SizedBox.shrink(),
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildTimeRangeSelector(TimeRange selected, bool isDark) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: TimeRange.values.length,
        itemBuilder: (context, index) {
          final range = TimeRange.values[index];
          final isSelected = range == selected;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: FilterChip(
              selected: isSelected,
              onSelected: (_) => ref.read(selectedTimeRangeProvider.notifier).state = range,
              label: Text(range.displayName),
              labelStyle: GoogleFonts.inter(
                color: isSelected ? Colors.white : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 12,
              ),
              selectedColor: AppColors.primaryStart,
              backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.circular),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWeightChart(List<BodyMeasurement> measurements, bool isDark) {
    if (measurements.isEmpty) {
      return _buildEmptyChart(isDark);
    }

    final spots = measurements.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.weight);
    }).toList();

    final minWeight = measurements.map((m) => m.weight).reduce(min);
    final maxWeight = measurements.map((m) => m.weight).reduce(max);
    final padding = (maxWeight - minWeight) * 0.1;

    return AnimatedBuilder(
      animation: _chartController,
      builder: (context, child) {
        return GlassmorphismCard(
          margin: const EdgeInsets.all(AppSpacing.md),
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 2,
                getDrawingHorizontalLine: (value) {
                  return FlLine(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                    strokeWidth: 1,
                  );
                },
              ),
              titlesData: FlTitlesData(
                show: true,
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        value.toStringAsFixed(1),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      );
                    },
                  ),
                ),
                bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              minX: 0,
              maxX: (measurements.length - 1).toDouble(),
              minY: minWeight - padding,
              maxY: maxWeight + padding,
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  gradient: AppColors.primaryGradient,
                  barWidth: 4,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryStart.withOpacity(0.3),
                        AppColors.primaryEnd.withOpacity(0.1),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => isDark ? AppColors.darkSurface : AppColors.lightSurface,
                  tooltipPadding: const EdgeInsets.all(AppSpacing.md),
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      final measurement = measurements[spot.x.toInt()];
                      return LineTooltipItem(
                        '${measurement.weight.toStringAsFixed(1)}kg\n${measurement.date.day}/${measurement.date.month}',
                        GoogleFonts.inter(
                          color: AppColors.primaryStart,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrentWeightStats(List<BodyMeasurement> measurements, bool isDark) {
    final current = measurements.last;
    final first = measurements.first;
    final weightChange = current.weight - first.weight;
    
    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Current',
              '${current.weight.toStringAsFixed(1)} kg',
              isDark,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _buildStatCard(
              'Change',
              '${weightChange > 0 ? '+' : ''}${weightChange.toStringAsFixed(1)} kg',
              isDark,
              valueColor: weightChange < 0 ? AppColors.success : AppColors.accent,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _buildStatCard(
              'BMI',
              current.bmi?.toStringAsFixed(1) ?? '--',
              isDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, bool isDark, {Color? valueColor}) {
    return GlassmorphismCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: AppTypography.bodySmall,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: AppTypography.titleMedium,
              fontWeight: AppTypography.weightBold,
              color: valueColor ?? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsTab(bool isDark) {
    final statsAsync = ref.watch(workoutStatsProvider);
    
    return statsAsync.when(
      data: (stats) => _buildStatsContent(stats, isDark),
      loading: () => _buildStatsLoading(isDark),
      error: (error, stack) => _buildStatsError(error, isDark),
    );
  }

  Widget _buildStatsContent(WorkoutStats stats, bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        // Main Stats Grid
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          children: [
            _buildStatTile(
              'Total Workouts',
              stats.totalWorkouts.toString(),
              Icons.fitness_center,
              AppColors.primaryStart,
              isDark,
            ),
            _buildStatTile(
              'Current Streak',
              '${stats.currentStreak} days',
              Icons.local_fire_department,
              AppColors.accent,
              isDark,
            ),
            _buildStatTile(
              'Total Time',
              '${(stats.totalMinutes / 60).floor()}h ${stats.totalMinutes % 60}m',
              Icons.access_time,
              AppColors.warning,
              isDark,
            ),
            _buildStatTile(
              'Calories',
              '${(stats.totalCalories / 1000).toStringAsFixed(1)}k',
              Icons.local_fire_department,
              AppColors.success,
              isDark,
            ),
          ],
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // This Week/Month
        GlassmorphismCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent Activity',
                style: GoogleFonts.poppins(
                  fontSize: AppTypography.titleMedium,
                  fontWeight: AppTypography.weightSemiBold,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _buildActivityRow('This Week', stats.thisWeekWorkouts, 7, isDark),
              const SizedBox(height: AppSpacing.sm),
              _buildActivityRow('This Month', stats.thisMonthWorkouts, 20, isDark),
            ],
          ),
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // Longest Streak
        GlassmorphismCard(
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primaryStart.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: const Icon(
                  Icons.emoji_events,
                  color: AppColors.primaryStart,
                  size: 32,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Longest Streak',
                      style: GoogleFonts.inter(
                        fontSize: AppTypography.bodyMedium,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                    Text(
                      '${stats.longestStreak} days',
                      style: GoogleFonts.poppins(
                        fontSize: AppTypography.headlineSmall,
                        fontWeight: AppTypography.weightBold,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatTile(String label, String value, IconData icon, Color color, bool isDark) {
    return GlassmorphismCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: AppTypography.weightBold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: AppTypography.bodyMedium,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityRow(String label, int value, int max, bool isDark) {
    final progress = value / max;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: AppTypography.bodyMedium,
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              ),
            ),
            Text(
              '$value / $max',
              style: GoogleFonts.inter(
                fontSize: AppTypography.bodyMedium,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryStart,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryStart),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementsTab(bool isDark) {
    final achievementsAsync = ref.watch(achievementsProvider);
    
    return achievementsAsync.when(
      data: (achievements) => _buildAchievementsContent(achievements, isDark),
      loading: () => _buildAchievementsLoading(isDark),
      error: (error, stack) => _buildAchievementsError(error, isDark),
    );
  }

  Widget _buildAchievementsContent(List<Achievement> achievements, bool isDark) {
    final earnedCount = achievements.where((a) => a.isEarned).length;
    final totalCount = achievements.length;
    
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        // Progress Overview
        GlassmorphismCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    earnedCount.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 48,
                      fontWeight: AppTypography.weightBold,
                      color: AppColors.success,
                    ),
                  ),
                  Text(
                    ' / $totalCount',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: AppTypography.weightSemiBold,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              Text(
                'Achievements Unlocked',
                style: GoogleFonts.inter(
                  fontSize: AppTypography.bodyMedium,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: earnedCount / totalCount,
                  backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.success),
                  minHeight: 12,
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // Achievement Grid
        ...achievements.map((achievement) => _buildAchievementCard(achievement, isDark)),
      ],
    );
  }

  Widget _buildAchievementCard(Achievement achievement, bool isDark) {
    return GlassmorphismCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      borderColor: achievement.isEarned ? achievement.color : null,
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: achievement.isEarned 
                ? achievement.color.withOpacity(0.2)
                : (isDark ? AppColors.darkElevated : AppColors.lightElevated),
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Center(
              child: Text(
                achievement.icon,
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        achievement.title,
                        style: GoogleFonts.poppins(
                          fontSize: AppTypography.titleSmall,
                          fontWeight: AppTypography.weightSemiBold,
                          color: achievement.isEarned 
                            ? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)
                            : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        ),
                      ),
                    ),
                    if (achievement.isEarned)
                      Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 20,
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: GoogleFonts.inter(
                    fontSize: AppTypography.bodySmall,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
                if (!achievement.isEarned) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: achievement.completionRate,
                            backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
                            valueColor: AlwaysStoppedAnimation<Color>(achievement.color),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '${achievement.progress}/${achievement.maxProgress}',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: achievement.color,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartLoading(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.primaryStart),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Loading chart data...',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartError(Object error, bool isDark) {
    return Center(
      child: Text(
        'Failed to load chart',
        style: GoogleFonts.inter(
          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        ),
      ),
    );
  }

  Widget _buildEmptyChart(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.show_chart,
            size: 64,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No data available',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.titleMedium,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsLoading(bool isDark) {
    return Center(
      child: CircularProgressIndicator(color: AppColors.primaryStart),
    );
  }

  Widget _buildStatsError(Object error, bool isDark) {
    return Center(
      child: Text(
        'Failed to load stats',
        style: GoogleFonts.inter(
          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        ),
      ),
    );
  }

  Widget _buildAchievementsLoading(bool isDark) {
    return Center(
      child: CircularProgressIndicator(color: AppColors.primaryStart),
    );
  }

  Widget _buildAchievementsError(Object error, bool isDark) {
    return Center(
      child: Text(
        'Failed to load achievements',
        style: GoogleFonts.inter(
          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        ),
      ),
    );
  }
}
