// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      age: (json['age'] as num).toInt(),
      gender: $enumDecode(_$GenderEnumMap, json['gender']),
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      bodyType: $enumDecode(_$BodyTypeEnumMap, json['bodyType']),
      fitnessLevel: $enumDecode(_$FitnessLevelEnumMap, json['fitnessLevel']),
      goals: (json['goals'] as List<dynamic>)
          .map((e) => $enumDecode(_$FitnessGoalEnumMap, e))
          .toList(),
      primaryGoal: json['primaryGoal'] as String,
      targetMuscleGroups: (json['targetMuscleGroups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      availableEquipment: (json['availableEquipment'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      workoutDurationMinutes:
          (json['workoutDurationMinutes'] as num?)?.toInt() ?? 30,
      weeklyWorkoutDays: (json['weeklyWorkoutDays'] as num?)?.toInt() ?? 3,
      bmi: (json['bmi'] as num?)?.toDouble() ?? 0.0,
      bodyFatPercentage: (json['bodyFatPercentage'] as num?)?.toDouble() ?? 0.0,
      restingHeartRate: (json['restingHeartRate'] as num?)?.toInt() ?? 0,
      injuries: (json['injuries'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      medicalConditions: (json['medicalConditions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? false,
      darkMode: json['darkMode'] as bool? ?? true,
      preferredLanguage: json['preferredLanguage'] as String? ?? 'en',
      measurementSystem: json['measurementSystem'] as String? ?? 'metric',
      membershipType: $enumDecodeNullable(
              _$MembershipTypeEnumMap, json['membershipType']) ??
          MembershipType.free,
      membershipExpiry: json['membershipExpiry'] == null
          ? null
          : DateTime.parse(json['membershipExpiry'] as String),
      autoRenewMembership: json['autoRenewMembership'] as bool? ?? false,
      botEnabled: json['botEnabled'] as bool? ?? true,
      botPersonality: $enumDecodeNullable(
              _$FriendlyBotPersonalityEnumMap, json['botPersonality']) ??
          FriendlyBotPersonality.friendly,
      botPreferences: (json['botPreferences'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      progressPhotos: (json['progressPhotos'] as List<dynamic>?)
              ?.map((e) => ProgressPhoto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workoutHistory: (json['workoutHistory'] as List<dynamic>?)
              ?.map((e) => WorkoutSession.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      bodyMeasurements: (json['bodyMeasurements'] as List<dynamic>?)
              ?.map((e) => BodyMeasurement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      profilePublic: json['profilePublic'] as bool? ?? false,
      bio: json['bio'] as String? ?? '',
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
      hapticFeedback: json['hapticFeedback'] as bool? ?? true,
      autoPlayVideos: json['autoPlayVideos'] as bool? ?? true,
      voiceSpeed: (json['voiceSpeed'] as num?)?.toDouble() ?? 0.8,
    );

Map<String, dynamic> _$$UserProfileImplToJson(_$UserProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'age': instance.age,
      'gender': _$GenderEnumMap[instance.gender]!,
      'height': instance.height,
      'weight': instance.weight,
      'bodyType': _$BodyTypeEnumMap[instance.bodyType]!,
      'fitnessLevel': _$FitnessLevelEnumMap[instance.fitnessLevel]!,
      'goals': instance.goals.map((e) => _$FitnessGoalEnumMap[e]!).toList(),
      'primaryGoal': instance.primaryGoal,
      'targetMuscleGroups': instance.targetMuscleGroups,
      'availableEquipment': instance.availableEquipment,
      'workoutDurationMinutes': instance.workoutDurationMinutes,
      'weeklyWorkoutDays': instance.weeklyWorkoutDays,
      'bmi': instance.bmi,
      'bodyFatPercentage': instance.bodyFatPercentage,
      'restingHeartRate': instance.restingHeartRate,
      'injuries': instance.injuries,
      'medicalConditions': instance.medicalConditions,
      'notificationsEnabled': instance.notificationsEnabled,
      'darkMode': instance.darkMode,
      'preferredLanguage': instance.preferredLanguage,
      'measurementSystem': instance.measurementSystem,
      'membershipType': _$MembershipTypeEnumMap[instance.membershipType]!,
      'membershipExpiry': instance.membershipExpiry?.toIso8601String(),
      'autoRenewMembership': instance.autoRenewMembership,
      'botEnabled': instance.botEnabled,
      'botPersonality':
          _$FriendlyBotPersonalityEnumMap[instance.botPersonality]!,
      'botPreferences': instance.botPreferences,
      'progressPhotos': instance.progressPhotos,
      'workoutHistory': instance.workoutHistory,
      'bodyMeasurements': instance.bodyMeasurements,
      'profilePublic': instance.profilePublic,
      'bio': instance.bio,
      'achievements': instance.achievements,
      'streakDays': instance.streakDays,
      'soundEnabled': instance.soundEnabled,
      'hapticFeedback': instance.hapticFeedback,
      'autoPlayVideos': instance.autoPlayVideos,
      'voiceSpeed': instance.voiceSpeed,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.nonBinary: 'nonBinary',
  Gender.preferNotToSay: 'preferNotToSay',
};

const _$BodyTypeEnumMap = {
  BodyType.ectomorph: 'ectomorph',
  BodyType.mesomorph: 'mesomorph',
  BodyType.endomorph: 'endomorph',
  BodyType.athletic: 'athletic',
  BodyType.hourglass: 'hourglass',
  BodyType.pear: 'pear',
  BodyType.apple: 'apple',
  BodyType.rectangle: 'rectangle',
};

const _$FitnessLevelEnumMap = {
  FitnessLevel.beginner: 'beginner',
  FitnessLevel.intermediate: 'intermediate',
  FitnessLevel.advanced: 'advanced',
  FitnessLevel.elite: 'elite',
};

const _$FitnessGoalEnumMap = {
  FitnessGoal.loseWeight: 'loseWeight',
  FitnessGoal.buildMuscle: 'buildMuscle',
  FitnessGoal.improveEndurance: 'improveEndurance',
  FitnessGoal.increaseStrength: 'increaseStrength',
  FitnessGoal.improveFlexibility: 'improveFlexibility',
  FitnessGoal.maintainWeight: 'maintainWeight',
  FitnessGoal.toneBody: 'toneBody',
  FitnessGoal.prepareForEvent: 'prepareForEvent',
  FitnessGoal.improveHealth: 'improveHealth',
  FitnessGoal.gainWeight: 'gainWeight',
};

const _$MembershipTypeEnumMap = {
  MembershipType.free: 'free',
  MembershipType.basic: 'basic',
  MembershipType.premium: 'premium',
  MembershipType.elite: 'elite',
};

const _$FriendlyBotPersonalityEnumMap = {
  FriendlyBotPersonality.friendly: 'friendly',
  FriendlyBotPersonality.motivational: 'motivational',
  FriendlyBotPersonality.tough: 'tough',
  FriendlyBotPersonality.professional: 'professional',
  FriendlyBotPersonality.funny: 'funny',
};

_$ProgressPhotoImpl _$$ProgressPhotoImplFromJson(Map<String, dynamic> json) =>
    _$ProgressPhotoImpl(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String? ?? '',
      measurements: (json['measurements'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ProgressPhotoImplToJson(_$ProgressPhotoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'imageUrl': instance.imageUrl,
      'date': instance.date.toIso8601String(),
      'notes': instance.notes,
      'measurements': instance.measurements,
    };

_$WorkoutSessionImpl _$$WorkoutSessionImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutSessionImpl(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      duration: Duration(microseconds: (json['duration'] as num).toInt()),
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => ExercisePerformed.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCaloriesBurned: (json['totalCaloriesBurned'] as num?)?.toInt() ?? 0,
      totalWeightLifted: (json['totalWeightLifted'] as num?)?.toDouble() ?? 0.0,
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$WorkoutSessionImplToJson(
        _$WorkoutSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'duration': instance.duration.inMicroseconds,
      'exercises': instance.exercises,
      'totalCaloriesBurned': instance.totalCaloriesBurned,
      'totalWeightLifted': instance.totalWeightLifted,
      'achievements': instance.achievements,
      'rating': instance.rating,
      'notes': instance.notes,
    };

_$ExercisePerformedImpl _$$ExercisePerformedImplFromJson(
        Map<String, dynamic> json) =>
    _$ExercisePerformedImpl(
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      sets: (json['sets'] as List<dynamic>)
          .map((e) => SetData.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalReps: (json['totalReps'] as num?)?.toInt() ?? 0,
      totalWeight: (json['totalWeight'] as num?)?.toDouble() ?? 0.0,
      restTimeSeconds: (json['restTimeSeconds'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ExercisePerformedImplToJson(
        _$ExercisePerformedImpl instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'name': instance.name,
      'sets': instance.sets,
      'totalReps': instance.totalReps,
      'totalWeight': instance.totalWeight,
      'restTimeSeconds': instance.restTimeSeconds,
    };

_$SetDataImpl _$$SetDataImplFromJson(Map<String, dynamic> json) =>
    _$SetDataImpl(
      reps: (json['reps'] as num).toInt(),
      weight: (json['weight'] as num?)?.toDouble() ?? 0.0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      rpe: (json['rpe'] as num?)?.toInt() ?? 0,
      isWarmup: json['isWarmup'] as bool? ?? false,
      isDropset: json['isDropset'] as bool? ?? false,
    );

Map<String, dynamic> _$$SetDataImplToJson(_$SetDataImpl instance) =>
    <String, dynamic>{
      'reps': instance.reps,
      'weight': instance.weight,
      'distance': instance.distance,
      'durationSeconds': instance.durationSeconds,
      'rpe': instance.rpe,
      'isWarmup': instance.isWarmup,
      'isDropset': instance.isDropset,
    };

_$BodyMeasurementImpl _$$BodyMeasurementImplFromJson(
        Map<String, dynamic> json) =>
    _$BodyMeasurementImpl(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      weight: (json['weight'] as num?)?.toDouble() ?? 0.0,
      bodyFat: (json['bodyFat'] as num?)?.toDouble() ?? 0.0,
      muscleMass: (json['muscleMass'] as num?)?.toDouble() ?? 0.0,
      waist: (json['waist'] as num?)?.toDouble() ?? 0.0,
      chest: (json['chest'] as num?)?.toDouble() ?? 0.0,
      arms: (json['arms'] as num?)?.toDouble() ?? 0.0,
      thighs: (json['thighs'] as num?)?.toDouble() ?? 0.0,
      hips: (json['hips'] as num?)?.toDouble() ?? 0.0,
      restingHeartRate: (json['restingHeartRate'] as num?)?.toInt() ?? 0,
      bloodPressureSystolic:
          (json['bloodPressureSystolic'] as num?)?.toInt() ?? 0,
      bloodPressureDiastolic:
          (json['bloodPressureDiastolic'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$BodyMeasurementImplToJson(
        _$BodyMeasurementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'weight': instance.weight,
      'bodyFat': instance.bodyFat,
      'muscleMass': instance.muscleMass,
      'waist': instance.waist,
      'chest': instance.chest,
      'arms': instance.arms,
      'thighs': instance.thighs,
      'hips': instance.hips,
      'restingHeartRate': instance.restingHeartRate,
      'bloodPressureSystolic': instance.bloodPressureSystolic,
      'bloodPressureDiastolic': instance.bloodPressureDiastolic,
    };
