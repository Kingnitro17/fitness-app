import 'package:freezed_annotation/freezed_annotation.dart';
import 'exercise.dart';

part 'workout.freezed.dart';
part 'workout.g.dart';

@freezed
class Workout with _$Workout {
  const factory Workout({
    required String id,
    required String name,
    required String type, // 'generated', 'custom', 'class'
    required List<Exercise> exercises,
    @Default(0) int totalSets,
    @Default(0) double estimatedDuration,
    @Default([]) List<String> notes,
    DateTime? createdAt,
    DateTime? syncedAt, // for offline sync
  }) = _Workout;

  factory Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);
}

class ServerTimestampConverter implements JsonConverter<DateTime?, dynamic> {
  const ServerTimestampConverter();

  @override
  DateTime? fromJson(dynamic json) => json is int ? DateTime.fromMillisecondsSinceEpoch(json) : null;

  @override
  dynamic toJson(DateTime? dateTime) => dateTime?.millisecondsSinceEpoch;
}

