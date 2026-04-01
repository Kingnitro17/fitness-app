import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.trending_up, size: 100, color: AppColors.primary),
            const SizedBox(height: 20),
            Text(
              'Progress',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            // Charts placeholder
            SizedBox(
              height: 200,
              child: Placeholder(color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

