import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'dart:async';

import '../../../core/theme/design_tokens.dart';
import '../../../shared/animations/glassmorphism_widgets.dart';

/// YouTube Video Model
class YouTubeVideo {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoId;
  final String duration;
  final String channelName;
  final String category;
  final int viewCount;
  final DateTime publishedAt;
  final List<String> tags;
  final String difficulty;
  final String workoutType;

  YouTubeVideo({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoId,
    required this.duration,
    required this.channelName,
    required this.category,
    required this.viewCount,
    required this.publishedAt,
    this.tags = const [],
    this.difficulty = 'Beginner',
    this.workoutType = 'General',
  });

  String get formattedViews {
    if (viewCount >= 1000000) {
      return '${(viewCount / 1000000).toStringAsFixed(1)}M';
    } else if (viewCount >= 1000) {
      return '${(viewCount / 1000).toStringAsFixed(1)}K';
    }
    return viewCount.toString();
  }
}

/// Providers
final youtubeServiceProvider = Provider<YouTubeService>((ref) => YouTubeService());

final selectedCategoryProvider = StateProvider<String>((ref) => 'All');
final selectedDifficultyProvider = StateProvider<String>((ref) => 'All');
final searchQueryProvider = StateProvider<String>((ref) => '');

final videosProvider = StreamProvider.family<List<YouTubeVideo>, String>((ref, category) {
  final service = ref.watch(youtubeServiceProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  final difficulty = ref.watch(selectedDifficultyProvider);
  return service.getVideos(category: category, searchQuery: searchQuery, difficulty: difficulty);
});

final featuredVideoProvider = StreamProvider<YouTubeVideo?>((ref) {
  final service = ref.watch(youtubeServiceProvider);
  return service.getFeaturedVideo();
});

/// YouTube Service
class YouTubeService {
  final List<YouTubeVideo> _mockVideos = [];

  YouTubeService() {
    _initializeMockVideos();
  }

  void _initializeMockVideos() {
    final categories = [
      'HIIT',
      'Yoga',
      'Strength',
      'Cardio',
      'Pilates',
      'Stretching',
      'Dance',
      'Meditation',
    ];

    final channels = [
      'Future Times Fitness',
      'Fitness Pro',
      'Yoga With Sarah',
      'HIIT Master',
      'Strength Academy',
    ];

    final difficulties = ['Beginner', 'Intermediate', 'Advanced'];

    // Generate 30 mock videos
    for (int i = 0; i < 30; i++) {
      final category = categories[i % categories.length];
      final channel = channels[i % channels.length];
      final difficulty = difficulties[i % difficulties.length];
      
      _mockVideos.add(YouTubeVideo(
        id: 'video_$i',
        title: '${category} Workout ${(i ~/ categories.length) + 1} - ${difficulty} Level',
        description: 'Join us for this amazing ${category.toLowerCase()} workout designed for ${difficulty.toLowerCase()} fitness enthusiasts. Follow along and get fit!',
        thumbnailUrl: 'https://img.youtube.com/vi/${_getVideoId(i)}/maxresdefault.jpg',
        videoId: _getVideoId(i),
        duration: '${15 + (i % 45)} min',
        channelName: channel,
        category: category,
        viewCount: 10000 + (i * 5000),
        publishedAt: DateTime.now().subtract(Duration(days: i * 7)),
        tags: [category, difficulty, 'Workout', 'Fitness'],
        difficulty: difficulty,
        workoutType: category,
      ));
    }
  }

  String _getVideoId(int index) {
    // Real YouTube video IDs for popular fitness videos
    final videoIds = [
      'ml6cT4AZdqI', // 20 min HIIT
      'v7AYKMP6rOE', // Yoga for beginners
      'rzKcLzXHcXQ', // Strength training
      'OuS1IVI9O6w', // Cardio workout
      'L_xrDAtyL3c', // Pilates
      'sTANio_2E0Q', // Full body stretch
      '1vRto-210MM', // Dance workout
      'inpok4MKVLM', // Meditation
    ];
    return videoIds[index % videoIds.length];
  }

  Stream<List<YouTubeVideo>> getVideos({
    String category = 'All',
    String searchQuery = '',
    String difficulty = 'All',
  }) async* {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filtered = _mockVideos;
    
    if (category != 'All') {
      filtered = filtered.where((v) => v.category == category).toList();
    }
    
    if (difficulty != 'All') {
      filtered = filtered.where((v) => v.difficulty == difficulty).toList();
    }
    
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((v) => 
        v.title.toLowerCase().contains(query) ||
        v.description.toLowerCase().contains(query) ||
        v.tags.any((tag) => tag.toLowerCase().contains(query))
      ).toList();
    }
    
    yield filtered;
  }

  Stream<YouTubeVideo?> getFeaturedVideo() async* {
    await Future.delayed(const Duration(milliseconds: 300));
    yield _mockVideos.first;
  }
}

/// YouTube Workouts Screen
class YouTubeWorkoutsScreen extends ConsumerStatefulWidget {
  const YouTubeWorkoutsScreen({super.key});

  @override
  ConsumerState<YouTubeWorkoutsScreen> createState() => _YouTubeWorkoutsScreenState();
}

class _YouTubeWorkoutsScreenState extends ConsumerState<YouTubeWorkoutsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _listController;

  final List<String> _categories = [
    'All',
    'HIIT',
    'Yoga',
    'Strength',
    'Cardio',
    'Pilates',
    'Stretching',
    'Dance',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
    _listController = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        _listController.forward(from: 0);
      }
    });
    _listController.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _listController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final selectedDifficulty = ref.watch(selectedDifficultyProvider);
    final videosAsync = ref.watch(videosProvider(selectedCategory));
    final featuredAsync = ref.watch(featuredVideoProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isDark),
            
            // Search Bar
            _buildSearchBar(searchQuery, isDark),
            
            // Difficulty Filter
            _buildDifficultyFilter(selectedDifficulty, isDark),
            
            // Category Tabs
            _buildCategoryTabs(isDark),
            
            // Featured Video
            featuredAsync.when(
              data: (video) => video != null 
                ? _buildFeaturedVideo(video, isDark)
                : const SizedBox.shrink(),
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            
            // Video List
            Expanded(
              child: videosAsync.when(
                data: (videos) => _buildVideoList(videos, isDark),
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Video Workouts',
                  style: GoogleFonts.poppins(
                    fontSize: AppTypography.headlineSmall,
                    fontWeight: AppTypography.weightBold,
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Premium fitness content from top trainers',
                  style: GoogleFonts.inter(
                    fontSize: AppTypography.bodyMedium,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: const Icon(
              Icons.play_circle_fill,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(String searchQuery, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: GlassmorphismCard(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: TextField(
          onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
          style: GoogleFonts.inter(
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
          decoration: InputDecoration(
            hintText: 'Search workouts...',
            hintStyle: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
            suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  onPressed: () => ref.read(searchQueryProvider.notifier).state = '',
                )
              : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyFilter(String selectedDifficulty, bool isDark) {
    final difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];
    
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: difficulties.length,
        itemBuilder: (context, index) {
          final difficulty = difficulties[index];
          final isSelected = difficulty == selectedDifficulty;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: FilterChip(
              selected: isSelected,
              onSelected: (_) => ref.read(selectedDifficultyProvider.notifier).state = difficulty,
              label: Text(difficulty),
              labelStyle: GoogleFonts.inter(
                color: isSelected ? Colors.white : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 12,
              ),
              selectedColor: _getDifficultyColor(difficulty),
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

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return AppColors.success;
      case 'Intermediate':
        return AppColors.warning;
      case 'Advanced':
        return AppColors.accent;
      default:
        return AppColors.primaryStart;
    }
  }

  Widget _buildCategoryTabs(bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        indicator: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(AppRadius.circular),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.w500),
        tabs: _categories.map((category) => Tab(text: category)).toList(),
        onTap: (index) {
          ref.read(selectedCategoryProvider.notifier).state = _categories[index];
        },
      ),
    );
  }

  Widget _buildFeaturedVideo(YouTubeVideo video, bool isDark) {
    return GestureDetector(
      onTap: () => _playVideo(video),
      child: GlassmorphismCard(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with Play Button
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.medium)),
                    image: DecorationImage(
                      image: NetworkImage(video.thumbnailUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.medium)),
                    gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.primaryStart.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(35),
                      boxShadow: AppShadows.glowPrimary,
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
                // Duration Badge
                Positioned(
                  bottom: AppSpacing.md,
                  right: AppSpacing.md,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(AppRadius.small),
                    ),
                    child: Text(
                      video.duration,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                // Featured Badge
                Positioned(
                  top: AppSpacing.md,
                  left: AppSpacing.md,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(AppRadius.small),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Featured',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            // Video Info
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: GoogleFonts.poppins(
                      fontSize: AppTypography.titleMedium,
                      fontWeight: AppTypography.weightSemiBold,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(video.difficulty).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppRadius.small),
                        ),
                        child: Text(
                          video.difficulty,
                          style: GoogleFonts.inter(
                            color: _getDifficultyColor(video.difficulty),
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Icon(
                        Icons.remove_red_eye,
                        size: 16,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        video.formattedViews,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        video.channelName,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryStart,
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

  Widget _buildVideoList(List<YouTubeVideo> videos, bool isDark) {
    if (videos.isEmpty) {
      return _buildEmptyState(isDark);
    }

    return AnimatedBuilder(
      animation: _listController,
      builder: (context, child) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          itemCount: videos.length,
          itemBuilder: (context, index) {
            final video = videos[index];
            final delay = index * 0.1;
            final animationValue = (_listController.value - delay).clamp(0.0, 1.0);
            
            return Transform.translate(
              offset: Offset(0, 50 * (1 - animationValue)),
              child: Opacity(
                opacity: animationValue,
                child: _buildVideoCard(video, isDark),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildVideoCard(YouTubeVideo video, bool isDark) {
    return GestureDetector(
      onTap: () => _playVideo(video),
      child: GlassmorphismCard(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            // Thumbnail
            Container(
              width: 120,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.small),
                image: DecorationImage(
                  image: NetworkImage(video.thumbnailUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.small),
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.5),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryStart.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        video.duration,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(width: AppSpacing.md),
            
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: GoogleFonts.poppins(
                      fontSize: AppTypography.bodyLarge,
                      fontWeight: AppTypography.weightSemiBold,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(video.difficulty).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppRadius.small),
                        ),
                        child: Text(
                          video.difficulty,
                          style: GoogleFonts.inter(
                            color: _getDifficultyColor(video.difficulty),
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        video.formattedViews,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    video.channelName,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.primaryStart,
                      fontWeight: FontWeight.w500,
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

  void _playVideo(YouTubeVideo video) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YouTubePlayerScreen(video: video),
      ),
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.primaryStart),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Loading videos...',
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
            'Failed to load videos',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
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
            Icons.videocam_off,
            size: 64,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No videos found',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.titleMedium,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Try adjusting your filters',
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

/// YouTube Player Screen
class YouTubePlayerScreen extends StatefulWidget {
  final YouTubeVideo video;

  const YouTubePlayerScreen({super.key, required this.video});

  @override
  State<YouTubePlayerScreen> createState() => _YouTubePlayerScreenState();
}

class _YouTubePlayerScreenState extends State<YouTubePlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.video.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
        captionLanguage: 'en',
        useHybridComposition: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Video Player
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: AppColors.primaryStart,
              progressColors: const ProgressBarColors(
                playedColor: AppColors.primaryStart,
                handleColor: AppColors.primaryEnd,
                backgroundColor: Colors.white24,
              ),
              topActions: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            
            // Video Info
            Expanded(
              child: Container(
                color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.video.title,
                        style: GoogleFonts.poppins(
                          fontSize: AppTypography.titleLarge,
                          fontWeight: AppTypography.weightBold,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryStart.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(AppRadius.small),
                            ),
                            child: Text(
                              widget.video.category,
                              style: GoogleFonts.inter(
                                color: AppColors.primaryStart,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            widget.video.formattedViews,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        widget.video.description,
                        style: GoogleFonts.inter(
                          fontSize: AppTypography.bodyMedium,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      
                      // Tags
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: widget.video.tags.map((tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkElevated : AppColors.lightElevated,
                            borderRadius: BorderRadius.circular(AppRadius.circular),
                          ),
                          child: Text(
                            '#$tag',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ),
                          ),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
