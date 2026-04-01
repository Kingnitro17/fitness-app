import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

@freezed
class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String name,
    required String description,
    required List<String> muscles,
    required String category,
    required String equipment,
    required String difficulty,
    required String videoAsset, // 'assets/exercises/bicep_curl.webp'
    @Default([]) List<String> tags,
    @Default(false) bool favorite,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) => _$ExerciseFromJson(json);
}

