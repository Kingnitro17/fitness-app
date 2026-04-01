import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(authStateProvider);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 100, color: AppColors.primary),
            const SizedBox(height: 20),
            Text(
              'Profile',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            if (userId != null) ...[
              Text('User ID: $userId'),
              ElevatedButton(
                onPressed: () => ref.read(authRepositoryProvider).signOut(),
                child: const Text('Sign Out'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

