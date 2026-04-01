// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExerciseImpl _$$ExerciseImplFromJson(Map<String, dynamic> json) =>
    _$ExerciseImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      muscles:
          (json['muscles'] as List<dynamic>).map((e) => e as String).toList(),
      category: json['category'] as String,
      equipment: json['equipment'] as String,
      difficulty: json['difficulty'] as String,
      videoAsset: json['videoAsset'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      favorite: json['favorite'] as bool? ?? false,
    );

Map<String, dynamic> _$$ExerciseImplToJson(_$ExerciseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'muscles': instance.muscles,
      'category': instance.category,
      'equipment': instance.equipment,
      'difficulty': instance.difficulty,
      'videoAsset': instance.videoAsset,
      'tags': instance.tags,
      'favorite': instance.favorite,
    };
