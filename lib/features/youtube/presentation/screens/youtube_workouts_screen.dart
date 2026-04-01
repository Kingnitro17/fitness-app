import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../core/theme/app_colors.dart';

class Workout {
  final String id;
  final String title;
  final String description;
  final String youtubeId;
  final String duration;
  final String difficulty;
  final List<String> tags;
  final String thumbnailUrl;

  Workout({
    required this.id,
    required this.title,
    required this.description,
    required this.youtubeId,
    required this.duration,
    required this.difficulty,
    required this.tags,
    required this.thumbnailUrl,
  });
}

class YoutubeWorkoutsScreen extends ConsumerStatefulWidget {
  const YoutubeWorkoutsScreen({super.key});

  @override
  ConsumerState<YoutubeWorkoutsScreen> createState() => _YoutubeWorkoutsScreenState();
}

class _YoutubeWorkoutsScreenState extends ConsumerState<YoutubeWorkoutsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final List<Workout> _workouts = [
    Workout(
      id: '1',
      title: 'HIIT Cardio Blast',
      description: 'High-intensity interval training to boost your metabolism and burn calories.',
      youtubeId: 'ml6cT4AZdqI',
      duration: '30 min',
      difficulty: 'Advanced',
      tags: ['HIIT', 'Cardio', 'Fat Loss'],
      thumbnailUrl: 'https://img.youtube.com/vi/ml6cT4AZdqI/maxresdefault.jpg',
    ),
    Workout(
      id: '2',
      title: 'Full Body Strength',
      description: 'Complete strength training workout targeting all major muscle groups.',
      youtubeId: 'rzKcLzXHcXQ',
      duration: '45 min',
      difficulty: 'Intermediate',
      tags: ['Strength', 'Full Body', 'Muscle Building'],
      thumbnailUrl: 'https://img.youtube.com/vi/rzKcLzXHcXQ/maxresdefault.jpg',
    ),
    Workout(
      id: '3',
      title: 'Yoga Flow',
      description: 'Relaxing yoga flow for flexibility and mindfulness.',
      youtubeId: 'v7AYKMP6rOE',
      duration: '60 min',
      difficulty: 'Beginner',
      tags: ['Yoga', 'Flexibility', 'Recovery'],
      thumbnailUrl: 'https://img.youtube.com/vi/v7AYKMP6rOE/maxresdefault.jpg',
    ),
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
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        elevation: 0,
        title: Text(
          'YouTube Workouts',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF667EEA),
          labelColor: const Color(0xFF667EEA),
          unselectedLabelColor: Colors.white.withOpacity(0.6),
          tabs: const [
            Tab(text: 'All Workouts'),
            Tab(text: 'Favorites'),
            Tab(text: 'Watch Later'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAllWorkoutsTab(),
          _buildFavoritesTab(),
          _buildWatchLaterTab(),
        ],
      ),
    );
  }

  Widget _buildAllWorkoutsTab() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: AnimationLimiter(
        child: ListView.builder(
          itemCount: _workouts.length,
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 375),
              delay: Duration(milliseconds: index * 100),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _buildWorkoutCard(_workouts[index]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildWorkoutCard(Workout workout) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF667EEA).withOpacity(0.1),
            const Color(0xFF764BA2).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF667EEA).withOpacity(0.3),
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WorkoutDetailScreen(workout: workout),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Thumbnail
              Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black,
                ),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(workout.thumbnailUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF667EEA),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      workout.description,
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: const Color(0xFF667EEA),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          workout.duration,
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.fitness_center,
                          color: const Color(0xFF764BA2),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          workout.difficulty,
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavoritesTab() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.network(
            'https://assets1.lottiefiles.com/packages/lf20_1a9a9j.json',
            height: 150,
            repeat: true,
            reverse: false,
            animate: true,
          ),
          const SizedBox(height: 20),
          Text(
            'Your favorite workouts will appear here',
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.7),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildWatchLaterTab() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.network(
            'https://assets1.lottiefiles.com/packages/lf20_1a9a9j.json',
            height: 150,
            repeat: true,
            reverse: false,
            animate: true,
          ),
          const SizedBox(height: 20),
          Text(
            'Workouts you save for later will appear here',
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.7),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class WorkoutDetailScreen extends StatelessWidget {
  final Workout workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          workout.title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          YoutubePlayer(
            controller: YoutubePlayerController(
              initialVideoId: workout.youtubeId,
              flags: const YoutubePlayerFlags(
                autoPlay: true,
                mute: false,
                enableCaption: true,
                captionLanguage: 'en',
              ),
            ),
            showVideoProgressIndicator: true,
            progressIndicatorColor: const Color(0xFF667EEA),
            progressColors: const ProgressBarColors(
              playedColor: Color(0xFF667EEA),
              handleColor: Color(0xFF764BA2),
              backgroundColor: Colors.white24,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF0A0E27),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      workout.description,
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: const Color(0xFF667EEA),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          workout.duration,
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Icon(
                          Icons.fitness_center,
                          color: const Color(0xFF764BA2),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          workout.difficulty,
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: workout.tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                            ),
                          ),
                          child: Text(
                            '#$tag',
                            style: GoogleFonts.inter(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
