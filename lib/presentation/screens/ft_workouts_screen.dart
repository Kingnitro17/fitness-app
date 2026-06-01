import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';
import '../../services/workout_service.dart';

class FtWorkoutsScreen extends StatelessWidget {
  const FtWorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      backgroundColor: t.background,
      appBar: AppBar(
        title: Text('Workouts', style: TextStyle(color: t.text, fontWeight: FontWeight.w900)),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_rounded),
          ),
          IconButton(
            tooltip: 'Search',
            onPressed: () => showSearch(context: context, delegate: _WorkoutSearchDelegate()),
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            tooltip: 'Chatbot',
            onPressed: () => context.push('/fitness-bot'),
            icon: const Icon(Icons.smart_toy_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FutureBuilder(
        future: WorkoutService().getWorkouts(),
        builder: (context, snapshot) {
          final items = snapshot.data ?? const [];
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Pick a category',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: t.text.withOpacity(0.92),
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                sliver: SliverToBoxAdapter(
                  child: SizedBox(
                    height: 120,
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, i) {
                        final c = _categories[i];
                        return _CategoryCard(
                          title: c.title,
                          imageUrl: c.imageUrl,
                          onTap: () {},
                        );
                      },
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Recommended for you',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: t.text.withOpacity(0.92),
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Filter',
                          style: TextStyle(color: t.text.withOpacity(0.78), fontWeight: FontWeight.w900),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 110),
                sliver: SliverList.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final w = items[i];
                    return Container(
                      decoration: BoxDecoration(
                        color: t.card,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 18,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(14),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(w.imageUrl, width: 56, height: 56, fit: BoxFit.cover),
                        ),
                        title: Text(w.title, style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
                        subtitle: Text(
                          '${w.minutes} min · ${w.description}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w700),
                        ),
                        trailing: Icon(Icons.chevron_right_rounded, color: t.textOnCard.withOpacity(0.55)),
                        onTap: () {},
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.title, required this.imageUrl, required this.onTap});
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return SizedBox(
      width: 220,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 22,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Positioned.fill(child: Image.network(imageUrl, fit: BoxFit.cover)),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.black.withOpacity(0.62),
                          Colors.black.withOpacity(0.10),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  bottom: 14,
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.white.withOpacity(0.20)),
                    ),
                    child: Text(
                      'New',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: t.yellowButton,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.16),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(Icons.play_arrow_rounded, color: t.yellowButtonText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

@immutable
class _WorkoutCategory {
  final String title;
  final String imageUrl;
  const _WorkoutCategory({required this.title, required this.imageUrl});
}

const _categories = <_WorkoutCategory>[
  _WorkoutCategory(
    title: 'Strength',
    imageUrl: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=1200&q=80',
  ),
  _WorkoutCategory(
    title: 'HIIT, Cardio',
    imageUrl: 'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=1200&q=80',
  ),
  _WorkoutCategory(
    title: 'Yoga, Stretch',
    imageUrl: 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=1200&q=80',
  ),
  _WorkoutCategory(
    title: 'Recovery',
    imageUrl: 'https://images.unsplash.com/photo-1512290923902-8a9f81dc236c?auto=format&fit=crop&w=1200&q=80',
  ),
  _WorkoutCategory(
    title: 'Breathwork',
    imageUrl: 'https://images.unsplash.com/photo-1529692236671-f1dc2e55b1b9?auto=format&fit=crop&w=1200&q=80',
  ),
];

class _WorkoutSearchDelegate extends SearchDelegate<void> {
  @override
  ThemeData appBarTheme(BuildContext context) {
    final t = context.ftTheme;
    return Theme.of(context).copyWith(
      appBarTheme: Theme.of(context).appBarTheme.copyWith(
            backgroundColor: t.background,
            foregroundColor: t.text,
          ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: t.text.withOpacity(0.55), fontWeight: FontWeight.w700),
        border: InputBorder.none,
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) => [
        if (query.isNotEmpty)
          IconButton(
            onPressed: () => query = '',
            icon: const Icon(Icons.clear_rounded),
          ),
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        onPressed: () => close(context, null),
        icon: const Icon(Icons.arrow_back_rounded),
      );

  @override
  Widget buildResults(BuildContext context) => _buildList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);

  Widget _buildList(BuildContext context) {
    final t = context.ftTheme;
    final q = query.trim().toLowerCase();
    final filtered = _categories.where((c) => c.title.toLowerCase().contains(q)).toList();
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final c = filtered[i];
        return Container(
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: t.text.withOpacity(0.08)),
          ),
          child: ListTile(
            title: Text(c.title, style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
            subtitle: Text('Tap to explore', style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w700)),
            trailing: Icon(Icons.chevron_right_rounded, color: t.textOnCard.withOpacity(0.50)),
            onTap: () => close(context, null),
          ),
        );
      },
    );
  }
}

/*
Video embedding reference (replace later):

// Local video asset:
// final controller = VideoPlayerController.asset('assets/sample_video.mp4');
// await controller.initialize();
// VideoPlayer(controller);

// YouTube placeholder:
// YoutubePlayer(controller: YoutubePlayerController(initialVideoId: 'VIDEO_ID', flags: YoutubePlayerFlags(autoPlay: false)));
*/

