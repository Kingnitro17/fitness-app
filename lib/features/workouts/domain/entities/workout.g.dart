// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutImpl _$$WorkoutImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalSets: (json['totalSets'] as num?)?.toInt() ?? 0,
      estimatedDuration: (json['estimatedDuration'] as num?)?.toDouble() ?? 0,
      notes:
          (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      syncedAt: json['syncedAt'] == null
          ? null
          : DateTime.parse(json['syncedAt'] as String),
    );

Map<String, dynamic> _$$WorkoutImplToJson(_$WorkoutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'exercises': instance.exercises,
      'totalSets': instance.totalSets,
      'estimatedDuration': instance.estimatedDuration,
      'notes': instance.notes,
      'createdAt': instance.createdAt?.toIso8601String(),
      'syncedAt': instance.syncedAt?.toIso8601String(),
    };
