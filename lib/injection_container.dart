import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'data/providers/supabase_client_provider.dart';
import 'data/repositories/supabase_auth_repository.dart';
import 'domain/repositories/auth_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Hive init
  if (!kIsWeb) {
    await Hive.initFlutter();
  }
  // Add Hive adapters later

  // Core
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // Repos
  sl.registerLazySingleton<AuthRepository>(() => SupabaseAuthRepository(sl()));

  // Blocs/Cubits (add later)
  // sl.registerFactory(() => WorkoutBloc(sl()));

  // Riverpod will use providers, GetIt for DI
}
