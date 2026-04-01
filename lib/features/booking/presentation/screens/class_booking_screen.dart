import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../core/theme/app_colors.dart';

class ClassBookingScreen extends ConsumerStatefulWidget {
  const ClassBookingScreen({super.key});

  @override
  ConsumerState<ClassBookingScreen> createState() => _ClassBookingScreenState();
}

class _ClassBookingScreenState extends ConsumerState<ClassBookingScreen>
    with TickerProviderStateMixin {
  late AnimationController _lottieController;
  late AnimationController _fadeController;
  late TabController _tabController;
  
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  Map<String, List<GymClass>> _classesByDate = {};
  List<GymClass> _bookedClasses = [];
  String _selectedCategory = 'all';
  
  final List<String> _categories = [
    'all',
    'yoga',
    'hiit',
    'strength',
    'cardio',
    'pilates',
    'boxing',
    'dance',
    'spinning',
  ];

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _tabController = TabController(length: 3, vsync: this);
    _fadeController.forward();
    _lottieController.repeat();
    _generateSampleClasses();
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _fadeController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _generateSampleClasses() {
    final now = DateTime.now();
    _classesByDate = {
      _formatDate(now): [
        GymClass(
          id: '1',
          name: 'Morning Yoga Flow',
          instructor: 'Sarah Johnson',
          category: 'yoga',
          startTime: now.copyWith(hour: 7, minute: 0),
          endTime: now.copyWith(hour: 8, minute: 0),
          duration: 60,
          maxParticipants: 20,
          currentParticipants: 12,
          difficulty: 'Beginner',
          price: 15.0,
          description: 'Start your day with a rejuvenating yoga flow',
          imageUrl: 'https://picsum.photos/yoga1',
        ),
        GymClass(
          id: '2',
          name: 'HIIT Blast',
          instructor: 'Mike Chen',
          category: 'hiit',
          startTime: now.copyWith(hour: 9, minute: 0),
          endTime: now.copyWith(hour: 9, minute: 45),
          duration: 45,
          maxParticipants: 15,
          currentParticipants: 15,
          difficulty: 'Advanced',
          price: 20.0,
          description: 'High-intensity interval training to boost metabolism',
          imageUrl: 'https://picsum.photos/hiit1',
        ),
        GymClass(
          id: '3',
          name: 'Strength Training',
          instructor: 'John Davis',
          category: 'strength',
          startTime: now.copyWith(hour: 17, minute: 0),
          endTime: now.copyWith(hour: 18, minute: 30),
          duration: 90,
          maxParticipants: 12,
          currentParticipants: 8,
          difficulty: 'Intermediate',
          price: 25.0,
          description: 'Build strength with compound movements',
          imageUrl: 'https://picsum.photos/strength1',
        ),
      ],
      _formatDate(now.add(const Duration(days: 1))): [
        GymClass(
          id: '4',
          name: 'Pilates Core',
          instructor: 'Emma Wilson',
          category: 'pilates',
          startTime: now.add(const Duration(days: 1)).copyWith(hour: 8, minute: 0),
          endTime: now.add(const Duration(days: 1)).copyWith(hour: 9, minute: 0),
          duration: 60,
          maxParticipants: 15,
          currentParticipants: 10,
          difficulty: 'Beginner',
          price: 18.0,
          description: 'Strengthen your core with pilates',
          imageUrl: 'https://picsum.photos/pilates1',
        ),
      ],
    };
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  List<GymClass> _getClassesForDay(DateTime day) {
    final dateStr = _formatDate(day);
    final classes = _classesByDate[dateStr] ?? [];
    
    if (_selectedCategory == 'all') {
      return classes;
    } else {
      return classes.where((c) => c.category == _selectedCategory).toList();
    }
  }

  bool _isClassBooked(GymClass gymClass) {
    return _bookedClasses.any((booked) => booked.id == gymClass.id);
  }

  void _bookClass(GymClass gymClass) {
    setState(() {
      _bookedClasses.add(gymClass);
      
      // Update current participants
      final dateStr = _formatDate(gymClass.startTime);
      final classes = _classesByDate[dateStr] ?? [];
      final classIndex = classes.indexWhere((c) => c.id == gymClass.id);
      if (classIndex != -1) {
        classes[classIndex] = gymClass.copyWith(
          currentParticipants: gymClass.currentParticipants + 1,
        );
        _classesByDate[dateStr] = classes;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Successfully booked ${gymClass.name}!',
          style: GoogleFonts.inter(),
        ),
        backgroundColor: const Color(0xFF4CAF50),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _cancelBooking(GymClass gymClass) {
    setState(() {
      _bookedClasses.removeWhere((booked) => booked.id == gymClass.id);
      
      // Update current participants
      final dateStr = _formatDate(gymClass.startTime);
      final classes = _classesByDate[dateStr] ?? [];
      final classIndex = classes.indexWhere((c) => c.id == gymClass.id);
      if (classIndex != -1) {
        classes[classIndex] = gymClass.copyWith(
          currentParticipants: gymClass.currentParticipants - 1,
        );
        _classesByDate[dateStr] = classes;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Cancelled booking for ${gymClass.name}',
          style: GoogleFonts.inter(),
        ),
        backgroundColor: const Color(0xFFE94B3C),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        title: Text(
          'Book Classes',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF667EEA),
          labelColor: const Color(0xFF667EEA),
          unselectedLabelColor: Colors.white.withOpacity(0.6),
          tabs: const [
            Tab(text: 'Schedule'),
            Tab(text: 'My Bookings'),
            Tab(text: 'Calendar'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildScheduleTab(),
          _buildMyBookingsTab(),
          _buildCalendarTab(),
        ],
      ),
    );
  }

  Widget _buildScheduleTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Category Filter
          _buildCategoryFilter(),
          
          const SizedBox(height: 24),
          
          // Calendar
          _buildCalendar(),
          
          const SizedBox(height: 24),
          
          // Classes List
          _buildClassesList(),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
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
                  category.toUpperCase(),
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF667EEA).withOpacity(0.3),
        ),
      ),
      child: TableCalendar<String>(
        firstDay: DateTime.now().subtract(const Duration(days: 30)),
        lastDay: DateTime.now().add(const Duration(days: 30)),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        eventLoader: (day) {
          final classes = _getClassesForDay(day);
          return classes.map((c) => c.name).toList();
        },
        calendarStyle: CalendarStyle(
          defaultTextStyle: GoogleFonts.inter(color: Colors.white),
          selectedTextStyle: GoogleFonts.inter(color: Colors.white),
          todayTextStyle: GoogleFonts.inter(color: const Color(0xFF667EEA)),
          defaultDecoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          selectedDecoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            ),
            shape: BoxShape.circle,
          ),
          todayDecoration: BoxDecoration(
            color: const Color(0xFF667EEA).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          markerDecoration: const BoxDecoration(
            color: Color(0xFFE94B3C),
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: HeaderStyle(
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          formatButtonVisible: false,
          leftChevronIcon: const Icon(
            Icons.chevron_left,
            color: Color(0xFF667EEA),
          ),
          rightChevronIcon: const Icon(
            Icons.chevron_right,
            color: Color(0xFF667EEA),
          ),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: GoogleFonts.inter(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
          ),
          weekendStyle: GoogleFonts.inter(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildClassesList() {
    final classes = _getClassesForDay(_selectedDay);
    
    if (classes.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
          ),
        ),
        child: Column(
          children: [
            Lottie.network(
              'https://assets2.lottiefiles.com/packages/lf20_l5jxjrcj.json',
              height: 100,
            ),
            const SizedBox(height: 16),
            Text(
              'No classes scheduled',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try selecting a different date',
              style: GoogleFonts.inter(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return AnimationLimiter(
      child: Column(
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 375),
          childAnimationBuilder: (child) => SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(child: child),
          ),
          children: classes.map((gymClass) {
            final isBooked = _isClassBooked(gymClass);
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isBooked
                      ? const Color(0xFF4CAF50)
                      : Colors.white.withOpacity(0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Class Image
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(gymClass.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Class Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              gymClass.name,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'with ${gymClass.instructor}',
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF667EEA).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    gymClass.category.toUpperCase(),
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFF667EEA),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: gymClass.difficulty == 'Beginner'
                                        ? const Color(0xFF4CAF50).withOpacity(0.2)
                                        : gymClass.difficulty == 'Intermediate'
                                            ? const Color(0xFFFF9800).withOpacity(0.2)
                                            : const Color(0xFFE94B3C).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    gymClass.difficulty.toUpperCase(),
                                    style: GoogleFonts.inter(
                                      color: gymClass.difficulty == 'Beginner'
                                          ? const Color(0xFF4CAF50)
                                          : gymClass.difficulty == 'Intermediate'
                                              ? const Color(0xFFFF9800)
                                              : const Color(0xFFE94B3C),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Time and Booking Info
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: const Color(0xFF667EEA),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${_formatTime(gymClass.startTime)} - ${_formatTime(gymClass.endTime)}',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.people,
                        color: const Color(0xFF667EEA),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${gymClass.currentParticipants}/${gymClass.maxParticipants}',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${gymClass.price.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF4CAF50),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Book/Cancel Button
                  SizedBox(
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: () {
                        if (isBooked) {
                          _cancelBooking(gymClass);
                        } else {
                          _bookClass(gymClass);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          gradient: isBooked
                              ? LinearGradient(
                                  colors: [
                                    const Color(0xFFE94B3C).withOpacity(0.8),
                                    const Color(0xFFE94B3C).withOpacity(0.6),
                                  ],
                                )
                              : const LinearGradient(
                                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                                ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isBooked ? 'Cancel Booking' : 'Book Class',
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
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildMyBookingsTab() {
    if (_bookedClasses.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.network(
              'https://assets3.lottiefiles.com/packages/lf20_a2chheio.json',
              height: 150,
            ),
            const SizedBox(height: 16),
            Text(
              'No booked classes yet',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Book your first class to get started',
              style: GoogleFonts.inter(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _bookedClasses.length,
        itemBuilder: (context, index) {
          final gymClass = _bookedClasses[index];
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 375),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF4CAF50).withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(gymClass.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              gymClass.name,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_formatDate(gymClass.startTime)} at ${_formatTime(gymClass.startTime)}',
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'with ${gymClass.instructor}',
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _cancelBooking(gymClass),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE94B3C).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Color(0xFFE94B3C),
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCalendarTab() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'Class Calendar View',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF667EEA).withOpacity(0.3),
                ),
              ),
              child: TableCalendar<String>(
                firstDay: DateTime.now().subtract(const Duration(days: 30)),
                lastDay: DateTime.now().add(const Duration(days: 30)),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                eventLoader: (day) {
                  final classes = _getClassesForDay(day);
                  return classes.map((c) => c.name).toList();
                },
                calendarStyle: CalendarStyle(
                  defaultTextStyle: GoogleFonts.inter(color: Colors.white),
                  selectedTextStyle: GoogleFonts.inter(color: Colors.white),
                  todayTextStyle: GoogleFonts.inter(color: const Color(0xFF667EEA)),
                  defaultDecoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    ),
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: const Color(0xFF667EEA).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: const BoxDecoration(
                    color: Color(0xFFE94B3C),
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: HeaderStyle(
                  titleTextStyle: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  formatButtonVisible: false,
                  leftChevronIcon: const Icon(
                    Icons.chevron_left,
                    color: Color(0xFF667EEA),
                  ),
                  rightChevronIcon: const Icon(
                    Icons.chevron_right,
                    color: Color(0xFF667EEA),
                  ),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                  weekendStyle: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class GymClass {
  final String id;
  final String name;
  final String instructor;
  final String category;
  final DateTime startTime;
  final DateTime endTime;
  final int duration;
  final int maxParticipants;
  final int currentParticipants;
  final String difficulty;
  final double price;
  final String description;
  final String imageUrl;

  GymClass({
    required this.id,
    required this.name,
    required this.instructor,
    required this.category,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.maxParticipants,
    required this.currentParticipants,
    required this.difficulty,
    required this.price,
    required this.description,
    required this.imageUrl,
  });

  GymClass copyWith({
    int? currentParticipants,
  }) {
    return GymClass(
      id: id,
      name: name,
      instructor: instructor,
      category: category,
      startTime: startTime,
      endTime: endTime,
      duration: duration,
      maxParticipants: maxParticipants,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      difficulty: difficulty,
      price: price,
      description: description,
      imageUrl: imageUrl,
    );
  }
}
