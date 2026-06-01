import '../models/workout.dart';

class WorkoutService {
  Future<List<Workout>> getWorkouts() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return const [
      Workout(
        id: 'wod-1',
        title: 'Workout of the Day',
        description: 'Full body strength + conditioning.',
        minutes: 35,
        imageUrl: 'https://picsum.photos/400/260',
      ),
      Workout(
        id: 'mobility-1',
        title: 'Mobility Reset',
        description: 'Hip + shoulder mobility flow.',
        minutes: 18,
        imageUrl: 'https://picsum.photos/401/260',
      ),
      Workout(
        id: 'hiit-1',
        title: 'HIIT Ignite',
        description: 'Intervals that torch calories.',
        minutes: 22,
        imageUrl: 'https://picsum.photos/402/260',
      ),
    ];
  }
}

