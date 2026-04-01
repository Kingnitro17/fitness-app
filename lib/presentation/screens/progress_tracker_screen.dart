import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/gym_theme.dart';

/// Progress Tracker Screen with Charts
class ProgressTrackerScreen extends StatefulWidget {
  const ProgressTrackerScreen({super.key});

  @override
  State<ProgressTrackerScreen> createState() => _ProgressTrackerScreenState();
}

class _ProgressTrackerScreenState extends State<ProgressTrackerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedTimeRange = 'Week';
  final List<String> timeRanges = ['Week', 'Month', 'Year'];

  // Mock data for charts
  final List<FlSpot> weightData = [
    const FlSpot(0, 80),
    const FlSpot(1, 79.5),
    const FlSpot(2, 79),
    const FlSpot(3, 78.5),
    const FlSpot(4, 78),
    const FlSpot(5, 77.5),
    const FlSpot(6, 77),
  ];

  final List<FlSpot> caloriesData = [
    const FlSpot(0, 2000),
    const FlSpot(1, 2200),
    const FlSpot(2, 1800),
    const FlSpot(3, 2400),
    const FlSpot(4, 2100),
    const FlSpot(5, 2300),
    const FlSpot(6, 2000),
  ];

  final List<FlSpot> workoutData = [
    const FlSpot(0, 3),
    const FlSpot(1, 4),
    const FlSpot(2, 5),
    const FlSpot(3, 3),
    const FlSpot(4, 6),
    const FlSpot(5, 4),
    const FlSpot(6, 5),
  ];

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
                    'Progress Tracker',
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
                    'Track your fitness journey',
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

            // Stats Cards
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Weight',
                      '77.0',
                      'kg',
                      Icons.monitor_weight,
                      GymColors.blue,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Workouts',
                      '24',
                      'this month',
                      Icons.fitness_center,
                      GymColors.primary,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Calories',
                      '2,100',
                      'avg/day',
                      Icons.local_fire_department,
                      GymColors.teal,
                      isDark,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Time Range Selector
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    'Time Range:',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark 
                        ? GymColors.darkTextPrimary 
                        : GymColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: timeRanges.map((range) {
                          final isSelected = range == selectedTimeRange;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              selected: isSelected,
                              onSelected: (_) {
                                setState(() => selectedTimeRange = range);
                              },
                              label: Text(range),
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
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tab Bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isDark 
                  ? GymColors.darkBgSecondary 
                  : GymColors.bgSecondary,
                borderRadius: BorderRadius.circular(GymRadius.radiusMd),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  gradient: GymColors.primaryGradient,
                  borderRadius: BorderRadius.circular(GymRadius.radiusMd),
                ),
                labelColor: GymColors.dark,
                unselectedLabelColor: isDark 
                  ? GymColors.darkTextSecondary 
                  : GymColors.textSecondary,
                labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                tabs: const [
                  Tab(text: 'Weight'),
                  Tab(text: 'Calories'),
                  Tab(text: 'Workouts'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Chart Area
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildWeightChart(isDark),
                  _buildCaloriesChart(isDark),
                  _buildWorkoutChart(isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String unit,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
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
            unit,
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

  Widget _buildWeightChart(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Weight Progress',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark 
                        ? GymColors.darkBorderLight.withValues(alpha: 0.3)
                        : GymColors.borderLight.withValues(alpha: 0.3),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(0),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: isDark 
                              ? GymColors.darkTextSecondary 
                              : GymColors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: weightData,
                    isCurved: true,
                    gradient: const LinearGradient(
                      colors: [GymColors.blue, GymColors.teal],
                    ),
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          GymColors.blue.withValues(alpha: 0.3),
                          GymColors.teal.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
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

  Widget _buildCaloriesChart(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daily Calories',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 500,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark 
                        ? GymColors.darkBorderLight.withValues(alpha: 0.3)
                        : GymColors.borderLight.withValues(alpha: 0.3),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 50,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(0),
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: isDark 
                              ? GymColors.darkTextSecondary 
                              : GymColors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: caloriesData.asMap().entries.map((entry) {
                  return BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                        toY: entry.value.y,
                        gradient: GymColors.primaryGradient,
                        width: 20,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutChart(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Workouts Per Week',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark 
                        ? GymColors.darkBorderLight.withValues(alpha: 0.3)
                        : GymColors.borderLight.withValues(alpha: 0.3),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(0),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: isDark 
                              ? GymColors.darkTextSecondary 
                              : GymColors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: workoutData,
                    isCurved: false,
                    color: GymColors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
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
