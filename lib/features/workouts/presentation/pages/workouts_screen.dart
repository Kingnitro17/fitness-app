import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fitness_center, size: 100, color: AppColors.primary),
            const SizedBox(height: 20),
            Text(
              'Workouts',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Generate workout
              },
              child: const Text('Generate Workout'),
            ),
            ElevatedButton(
              onPressed: () {
                // Browse exercises
              },
              child: const Text('Exercise Library'),
            ),
          ],
        ),
      ),
    );
  }
}

