import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'dart:collection';

import '../../../core/theme/design_tokens.dart';
import '../../../shared/animations/glassmorphism_widgets.dart';

/// Booking Data Models
class FitnessClass {
  final String id;
  final String name;
  final String instructor;
  final DateTime startTime;
  final DateTime endTime;
  final int maxCapacity;
  final int bookedCount;
  final String type;
  final String difficulty;
  final String description;
  final String imageUrl;
  final List<String> equipment;
  final bool isWaitlistAvailable;

  FitnessClass({
    required this.id,
    required this.name,
    required this.instructor,
    required this.startTime,
    required this.endTime,
    required this.maxCapacity,
    this.bookedCount = 0,
    required this.type,
    required this.difficulty,
    required this.description,
    required this.imageUrl,
    this.equipment = const [],
    this.isWaitlistAvailable = true,
  });

  bool get isFull => bookedCount >= maxCapacity;
  int get availableSpots => maxCapacity - bookedCount;
  double get occupancyRate => bookedCount / maxCapacity;

  FitnessClass copyWith({
    String? id,
    String? name,
    String? instructor,
    DateTime? startTime,
    DateTime? endTime,
    int? maxCapacity,
    int? bookedCount,
    String? type,
    String? difficulty,
    String? description,
    String? imageUrl,
    List<String>? equipment,
    bool? isWaitlistAvailable,
  }) {
    return FitnessClass(
      id: id ?? this.id,
      name: name ?? this.name,
      instructor: instructor ?? this.instructor,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      maxCapacity: maxCapacity ?? this.maxCapacity,
      bookedCount: bookedCount ?? this.bookedCount,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      equipment: equipment ?? this.equipment,
      isWaitlistAvailable: isWaitlistAvailable ?? this.isWaitlistAvailable,
    );
  }
}

class Booking {
  final String id;
  final String classId;
  final String userId;
  final DateTime bookingTime;
  final BookingStatus status;
  final bool isWaitlist;

  Booking({
    required this.id,
    required this.classId,
    required this.userId,
    required this.bookingTime,
    this.status = BookingStatus.confirmed,
    this.isWaitlist = false,
  });
}

enum BookingStatus {
  confirmed,
  cancelled,
  completed,
  noShow,
}

/// Providers
final bookingServiceProvider = Provider<BookingService>((ref) => BookingService());

final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());
final calendarFormatProvider = StateProvider<CalendarFormat>((ref) => CalendarFormat.week);
final selectedClassTypeProvider = StateProvider<String?>((ref) => null);

final classesForDayProvider = StreamProvider.family<List<FitnessClass>, DateTime>((ref, date) {
  final service = ref.watch(bookingServiceProvider);
  return service.getClassesForDay(date);
});

final userBookingsProvider = StreamProvider<List<Booking>>((ref) {
  final service = ref.watch(bookingServiceProvider);
  return service.getUserBookings();
});

/// Booking Service
class BookingService {
  final List<FitnessClass> _mockClasses = [];
  final List<Booking> _mockBookings = [];

  BookingService() {
    _initializeMockData();
  }

  void _initializeMockData() {
    final now = DateTime.now();
    final types = ['Yoga', 'HIIT', 'Strength', 'Spin', 'Pilates', 'Boxing'];
    final instructors = ['Sarah Johnson', 'Mike Chen', 'Emma Davis', 'Alex Rivera', 'Lisa Park'];
    final difficulties = ['Beginner', 'Intermediate', 'Advanced'];

    // Generate classes for the next 30 days
    for (int day = 0; day < 30; day++) {
      final date = now.add(Duration(days: day));
      
      // Morning classes
      for (int i = 0; i < 3; i++) {
        final hour = 6 + i * 2; // 6 AM, 8 AM, 10 AM
        _mockClasses.add(FitnessClass(
          id: 'class_${day}_$i',
          name: '${types[i % types.length]} Flow',
          instructor: instructors[i % instructors.length],
          startTime: DateTime(date.year, date.month, date.day, hour, 0),
          endTime: DateTime(date.year, date.month, date.day, hour + 1, 0),
          maxCapacity: 20 + (i * 5),
          bookedCount: (15 + i * 3).clamp(0, 25),
          type: types[i % types.length],
          difficulty: difficulties[i % difficulties.length],
          description: 'Energizing ${types[i % types.length].toLowerCase()} session to start your day strong!',
          imageUrl: 'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=400',
          equipment: ['Mat', 'Weights', 'Bands'],
        ));
      }
      
      // Evening classes
      for (int i = 0; i < 3; i++) {
        final hour = 17 + i * 2; // 5 PM, 7 PM, 9 PM
        _mockClasses.add(FitnessClass(
          id: 'class_${day}_eve_$i',
          name: 'Power ${types[(i + 3) % types.length]}',
          instructor: instructors[(i + 2) % instructors.length],
          startTime: DateTime(date.year, date.month, date.day, hour, 0),
          endTime: DateTime(date.year, date.month, date.day, hour + 1, 0),
          maxCapacity: 25,
          bookedCount: (20 + i * 2).clamp(0, 25),
          type: types[(i + 3) % types.length],
          difficulty: difficulties[(i + 1) % difficulties.length],
          description: 'High-intensity evening workout to release stress and build strength.',
          imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400',
          equipment: ['Weights', 'Kettlebell', 'Box'],
        ));
      }
    }
  }

  Stream<List<FitnessClass>> getClassesForDay(DateTime date) async* {
    await Future.delayed(const Duration(milliseconds: 300)); // Simulate network
    
    final classes = _mockClasses.where((c) => 
      c.startTime.year == date.year &&
      c.startTime.month == date.month &&
      c.startTime.day == date.day
    ).toList();
    
    classes.sort((a, b) => a.startTime.compareTo(b.startTime));
    yield classes;
  }

  Stream<List<Booking>> getUserBookings() async* {
    await Future.delayed(const Duration(milliseconds: 200));
    yield _mockBookings.where((b) => b.status == BookingStatus.confirmed).toList();
  }

  Future<bool> bookClass(String classId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final fitnessClass = _mockClasses.firstWhere((c) => c.id == classId);
    
    if (fitnessClass.isFull && !fitnessClass.isWaitlistAvailable) {
      return false;
    }

    final booking = Booking(
      id: 'booking_${DateTime.now().millisecondsSinceEpoch}',
      classId: classId,
      userId: userId,
      bookingTime: DateTime.now(),
      isWaitlist: fitnessClass.isFull,
    );

    _mockBookings.add(booking);
    
    // Update class booked count
    final index = _mockClasses.indexWhere((c) => c.id == classId);
    if (index != -1 && !fitnessClass.isFull) {
      _mockClasses[index] = fitnessClass.copyWith(
        bookedCount: fitnessClass.bookedCount + 1,
      );
    }

    return true;
  }

  Future<bool> cancelBooking(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _mockBookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final booking = _mockBookings[index];
      _mockBookings[index] = Booking(
        id: booking.id,
        classId: booking.classId,
        userId: booking.userId,
        bookingTime: booking.bookingTime,
        status: BookingStatus.cancelled,
        isWaitlist: booking.isWaitlist,
      );
      return true;
    }
    return false;
  }
}

/// Class Booking Screen
class ClassBookingScreen extends ConsumerStatefulWidget {
  const ClassBookingScreen({super.key});

  @override
  ConsumerState<ClassBookingScreen> createState() => _ClassBookingScreenState();
}

class _ClassBookingScreenState extends ConsumerState<ClassBookingScreen>
    with TickerProviderStateMixin {
  late AnimationController _calendarController;
  late AnimationController _listController;

  @override
  void initState() {
    super.initState();
    _calendarController = AnimationController(
      duration: AppAnimations.normal,
      vsync: this,
    );
    _listController = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _calendarController.forward();
    _listController.forward();
  }

  @override
  void dispose() {
    _calendarController.dispose();
    _listController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedDate = ref.watch(selectedDateProvider);
    final calendarFormat = ref.watch(calendarFormatProvider);
    final selectedType = ref.watch(selectedClassTypeProvider);
    final classesAsync = ref.watch(classesForDayProvider(selectedDate));
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isDark),
            
            // Calendar
            _buildCalendar(selectedDate, calendarFormat, isDark),
            
            // Filter Chips
            _buildFilterChips(selectedType, isDark),
            
            // Class List
            Expanded(
              child: classesAsync.when(
                data: (classes) => _buildClassList(classes, selectedType, isDark),
                loading: () => _buildLoadingState(isDark),
                error: (error, stack) => _buildErrorState(error, isDark),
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
            'Class Schedule',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.headlineSmall,
              fontWeight: AppTypography.weightBold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Book your next workout session',
            style: GoogleFonts.inter(
              fontSize: AppTypography.bodyMedium,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar(DateTime selectedDate, CalendarFormat format, bool isDark) {
    return AnimatedBuilder(
      animation: _calendarController,
      builder: (context, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.2),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: _calendarController,
            curve: Curves.easeOut,
          )),
          child: FadeTransition(
            opacity: _calendarController,
            child: GlassmorphismCard(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: TableCalendar(
                firstDay: DateTime.now().subtract(const Duration(days: 30)),
                lastDay: DateTime.now().add(const Duration(days: 90)),
                focusedDay: selectedDate,
                selectedDayPredicate: (day) => isSameDay(selectedDate, day),
                calendarFormat: format,
                onFormatChanged: (format) {
                  ref.read(calendarFormatProvider.notifier).state = format;
                },
                onDaySelected: (selectedDay, focusedDay) {
                  ref.read(selectedDateProvider.notifier).state = selectedDay;
                  _listController.forward(from: 0);
                },
                headerStyle: HeaderStyle(
                  titleTextStyle: GoogleFonts.poppins(
                    fontSize: AppTypography.titleMedium,
                    fontWeight: AppTypography.weightSemiBold,
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                  formatButtonVisible: true,
                  formatButtonDecoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.small),
                  ),
                  formatButtonTextStyle: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                calendarStyle: CalendarStyle(
                  defaultTextStyle: GoogleFonts.inter(
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                  weekendTextStyle: GoogleFonts.inter(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  selectedTextStyle: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  todayTextStyle: GoogleFonts.inter(
                    color: AppColors.primaryStart,
                    fontWeight: FontWeight.bold,
                  ),
                  selectedDecoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryStart, width: 2),
                    shape: BoxShape.circle,
                  ),
                  markersMaxCount: 3,
                  markerDecoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: GoogleFonts.inter(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w600,
                  ),
                  weekendStyle: GoogleFonts.inter(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, date, events) {
                    if (events.isNotEmpty) {
                      return Positioned(
                        bottom: 1,
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }
                    return null;
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilterChips(String? selectedType, bool isDark) {
    final types = ['All', 'Yoga', 'HIIT', 'Strength', 'Spin', 'Pilates'];
    
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: types.length,
        itemBuilder: (context, index) {
          final type = types[index];
          final isSelected = (type == 'All' && selectedType == null) || 
                            type == selectedType;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: FilterChip(
              selected: isSelected,
              onSelected: (selected) {
                ref.read(selectedClassTypeProvider.notifier).state = 
                  type == 'All' ? null : type;
              },
              label: Text(type),
              labelStyle: GoogleFonts.inter(
                color: isSelected 
                  ? Colors.white 
                  : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 13,
              ),
              selectedColor: AppColors.primaryStart,
              backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
              checkmarkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.circular),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClassList(List<FitnessClass> classes, String? selectedType, bool isDark) {
    final filteredClasses = selectedType == null 
      ? classes 
      : classes.where((c) => c.type == selectedType).toList();

    if (filteredClasses.isEmpty) {
      return _buildEmptyState(isDark);
    }

    return AnimatedBuilder(
      animation: _listController,
      builder: (context, child) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          itemCount: filteredClasses.length,
          itemBuilder: (context, index) {
            final fitnessClass = filteredClasses[index];
            final delay = index * 0.1;
            
            return AnimatedBuilder(
              animation: _listController,
              builder: (context, child) {
                final animationValue = (_listController.value - delay).clamp(0.0, 1.0);
                return Transform.translate(
                  offset: Offset(0, 50 * (1 - animationValue)),
                  child: Opacity(
                    opacity: animationValue,
                    child: _buildClassCard(fitnessClass, isDark),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildClassCard(FitnessClass fitnessClass, bool isDark) {
    final isFull = fitnessClass.isFull;
    final occupancyColor = fitnessClass.occupancyRate > 0.8 
      ? AppColors.accent 
      : (fitnessClass.occupancyRate > 0.5 ? AppColors.warning : AppColors.success);

    return GlassmorphismCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          // Class Image & Header
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.medium)),
              image: DecorationImage(
                image: NetworkImage(fitnessClass.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.medium)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    isDark ? AppColors.darkSurface : AppColors.lightSurface,
                  ],
                ),
              ),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryStart.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppRadius.small),
                        ),
                        child: Text(
                          fitnessClass.type,
                          style: GoogleFonts.inter(
                            color: AppColors.primaryStart,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(fitnessClass.difficulty).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppRadius.small),
                        ),
                        child: Text(
                          fitnessClass.difficulty,
                          style: GoogleFonts.inter(
                            color: _getDifficultyColor(fitnessClass.difficulty),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Class Details
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fitnessClass.name,
                  style: GoogleFonts.poppins(
                    fontSize: AppTypography.titleMedium,
                    fontWeight: AppTypography.weightSemiBold,
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      size: 16,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      fitnessClass.instructor,
                      style: GoogleFonts.inter(
                        fontSize: AppTypography.bodySmall,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                
                // Time & Capacity
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 16,
                            color: AppColors.primaryStart,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            DateFormat('h:mm a').format(fitnessClass.startTime),
                            style: GoogleFonts.inter(
                              fontSize: AppTypography.bodyMedium,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                          Text(
                            ' - ${DateFormat('h:mm a').format(fitnessClass.endTime)}',
                            style: GoogleFonts.inter(
                              fontSize: AppTypography.bodySmall,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Capacity indicator
                    Row(
                      children: [
                        Icon(
                          Icons.people,
                          size: 16,
                          color: occupancyColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${fitnessClass.availableSpots}/${fitnessClass.maxCapacity}',
                          style: GoogleFonts.inter(
                            fontSize: AppTypography.bodySmall,
                            fontWeight: FontWeight.w600,
                            color: occupancyColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: AppSpacing.md),
                
                // Book Button
                ScaleButton(
                  onTap: isFull ? () {} : () => _bookClass(fitnessClass),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    decoration: BoxDecoration(
                      gradient: isFull ? null : AppColors.primaryGradient,
                      color: isFull ? (isDark ? AppColors.darkElevated : AppColors.lightElevated) : null,
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                    ),
                    child: Text(
                      isFull 
                        ? (fitnessClass.isWaitlistAvailable ? 'Join Waitlist' : 'Class Full')
                        : 'Book Class',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: isFull 
                          ? (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight)
                          : Colors.white,
                        fontSize: AppTypography.bodyLarge,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return AppColors.success;
      case 'intermediate':
        return AppColors.warning;
      case 'advanced':
        return AppColors.accent;
      default:
        return AppColors.primaryStart;
    }
  }

  void _bookClass(FitnessClass fitnessClass) async {
    final service = ref.read(bookingServiceProvider);
    final success = await service.bookClass(fitnessClass.id, 'current_user');
    
    if (success) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              fitnessClass.isFull 
                ? 'Added to waitlist for ${fitnessClass.name}'
                : 'Successfully booked ${fitnessClass.name}!',
            ),
            backgroundColor: fitnessClass.isFull ? AppColors.warning : AppColors.success,
          ),
        );
      }
      ref.refresh(classesForDayProvider(ref.read(selectedDateProvider)));
    }
  }

  Widget _buildLoadingState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColors.primaryStart,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Loading classes...',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(Object error, bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: AppColors.accent,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Failed to load classes',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ElevatedButton(
            onPressed: () {
              ref.refresh(classesForDayProvider(ref.read(selectedDateProvider)));
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy,
            size: 64,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No classes available',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.titleMedium,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Try selecting a different date or filter',
            style: GoogleFonts.inter(
              fontSize: AppTypography.bodyMedium,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
