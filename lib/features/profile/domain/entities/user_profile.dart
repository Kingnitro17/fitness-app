import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:equatable/equatable.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String name,
    required String email,
    required DateTime createdAt,
    required DateTime updatedAt,
    
    // Basic Demographics
    required int age,
    required Gender gender,
    required double height, // in cm
    required double weight, // in kg
    required BodyType bodyType,
    required FitnessLevel fitnessLevel,
    
    // Goals
    required List<FitnessGoal> goals,
    required String primaryGoal,
    
    // Physical Attributes
    @Default([]) List<String> targetMuscleGroups,
    @Default([]) List<String> availableEquipment,
    @Default(30) int workoutDurationMinutes, // preferred workout duration
    @Default(3) int weeklyWorkoutDays,
    
    // Health Metrics
    @Default(0.0) double bmi,
    @Default(0.0) double bodyFatPercentage,
    @Default(0) int restingHeartRate,
    @Default([]) List<String> injuries,
    @Default([]) List<String> medicalConditions,
    
    // Preferences
    @Default(false) bool notificationsEnabled,
    @Default(true) bool darkMode,
    @Default('en') String preferredLanguage,
    @Default('metric') String measurementSystem, // metric or imperial
    
    // Membership
    @Default(MembershipType.free) MembershipType membershipType,
    DateTime? membershipExpiry,
    @Default(false) bool autoRenewMembership,
    
    // AI Bot Preferences
    @Default(true) bool botEnabled,
    @Default(FriendlyBotPersonality.friendly) FriendlyBotPersonality botPersonality,
    @Default([]) List<String> botPreferences,
    
    // Progress Tracking
    @Default([]) List<ProgressPhoto> progressPhotos,
    @Default([]) List<WorkoutSession> workoutHistory,
    @Default([]) List<BodyMeasurement> bodyMeasurements,
    
    // Social
    @Default(false) bool profilePublic,
    @Default('') String bio,
    @Default([]) List<String> achievements,
    @Default(0) int streakDays,
    
    // App Settings
    @Default(true) bool soundEnabled,
    @Default(true) bool hapticFeedback,
    @Default(true) bool autoPlayVideos,
    @Default(0.8) double voiceSpeed,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
}

enum Gender {
  male,
  female,
  nonBinary,
  preferNotToSay;
  
  String get displayName {
    switch (this) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.nonBinary:
        return 'Non-Binary';
      case Gender.preferNotToSay:
        return 'Prefer Not to Say';
    }
  }
}

enum BodyType {
  ectomorph,
  mesomorph,
  endomorph,
  athletic,
  hourglass,
  pear,
  apple,
  rectangle;
  
  String get displayName {
    switch (this) {
      case BodyType.ectomorph:
        return 'Ectomorph (Lean)';
      case BodyType.mesomorph:
        return 'Mesomorph (Muscular)';
      case BodyType.endomorph:
        return 'Endomorph (Soft)';
      case BodyType.athletic:
        return 'Athletic';
      case BodyType.hourglass:
        return 'Hourglass';
      case BodyType.pear:
        return 'Pear Shape';
      case BodyType.apple:
        return 'Apple Shape';
      case BodyType.rectangle:
        return 'Rectangle';
    }
  }
  
  String get description {
    switch (this) {
      case BodyType.ectomorph:
        return 'Naturally lean, difficulty gaining muscle';
      case BodyType.mesomorph:
        return 'Naturally muscular, responds well to exercise';
      case BodyType.endomorph:
        return 'Naturally softer, tendency to store fat';
      case BodyType.athletic:
        return 'Well-balanced, athletic build';
      case BodyType.hourglass:
        return 'Curvy, balanced proportions';
      case BodyType.pear:
        return 'Wider hips, narrower shoulders';
      case BodyType.apple:
        return 'Wider midsection, carries weight around waist';
      case BodyType.rectangle:
        return 'Straight, balanced measurements';
    }
  }
}

enum FitnessLevel {
  beginner,
  intermediate,
  advanced,
  elite;
  
  String get displayName {
    switch (this) {
      case FitnessLevel.beginner:
        return 'Beginner (0-6 months)';
      case FitnessLevel.intermediate:
        return 'Intermediate (6-24 months)';
      case FitnessLevel.advanced:
        return 'Advanced (2-5 years)';
      case FitnessLevel.elite:
        return 'Elite (5+ years)';
    }
  }
  
  int get experienceMonths {
    switch (this) {
      case FitnessLevel.beginner:
        return 3;
      case FitnessLevel.intermediate:
        return 15;
      case FitnessLevel.advanced:
        return 42;
      case FitnessLevel.elite:
        return 60;
    }
  }
}

enum FitnessGoal {
  loseWeight,
  buildMuscle,
  improveEndurance,
  increaseStrength,
  improveFlexibility,
  maintainWeight,
  toneBody,
  prepareForEvent,
  improveHealth,
  gainWeight;
  
  String get displayName {
    switch (this) {
      case FitnessGoal.loseWeight:
        return 'Lose Weight';
      case FitnessGoal.buildMuscle:
        return 'Build Muscle';
      case FitnessGoal.improveEndurance:
        return 'Improve Endurance';
      case FitnessGoal.increaseStrength:
        return 'Increase Strength';
      case FitnessGoal.improveFlexibility:
        return 'Improve Flexibility';
      case FitnessGoal.maintainWeight:
        return 'Maintain Weight';
      case FitnessGoal.toneBody:
        return 'Tone Body';
      case FitnessGoal.prepareForEvent:
        return 'Prepare for Event';
      case FitnessGoal.improveHealth:
        return 'Improve Health';
      case FitnessGoal.gainWeight:
        return 'Gain Weight';
    }
  }
}

enum MembershipType {
  free,
  basic,
  premium,
  elite;
  
  String get displayName {
    switch (this) {
      case MembershipType.free:
        return 'Free';
      case MembershipType.basic:
        return 'Basic';
      case MembershipType.premium:
        return 'Premium';
      case MembershipType.elite:
        return 'Elite';
    }
  }
  
  double get monthlyPrice {
    switch (this) {
      case MembershipType.free:
        return 0.0;
      case MembershipType.basic:
        return 9.99;
      case MembershipType.premium:
        return 19.99;
      case MembershipType.elite:
        return 39.99;
    }
  }
}

enum FriendlyBotPersonality {
  friendly,
  motivational,
  tough,
  professional,
  funny;
  
  String get displayName {
    switch (this) {
      case FriendlyBotPersonality.friendly:
        return 'Friendly & Encouraging';
      case FriendlyBotPersonality.motivational:
        return 'Motivational Coach';
      case FriendlyBotPersonality.tough:
        return 'Tough Trainer';
      case FriendlyBotPersonality.professional:
        return 'Professional Expert';
      case FriendlyBotPersonality.funny:
        return 'Fun & Energetic';
    }
  }
}

@freezed
class ProgressPhoto with _$ProgressPhoto {
  const factory ProgressPhoto({
    required String id,
    required String imageUrl,
    required DateTime date,
    @Default('') String notes,
    @Default([]) List<double> measurements,
  }) = _ProgressPhoto;

  factory ProgressPhoto.fromJson(Map<String, dynamic> json) => _$ProgressPhotoFromJson(json);
}

@freezed
class WorkoutSession with _$WorkoutSession {
  const factory WorkoutSession({
    required String id,
    required DateTime date,
    required Duration duration,
    required List<ExercisePerformed> exercises,
    @Default(0) int totalCaloriesBurned,
    @Default(0.0) double totalWeightLifted,
    @Default([]) List<String> achievements,
    @Default(0) int rating, // 1-5 stars
    @Default('') String notes,
  }) = _WorkoutSession;

  factory WorkoutSession.fromJson(Map<String, dynamic> json) => _$WorkoutSessionFromJson(json);
}

@freezed
class ExercisePerformed with _$ExercisePerformed {
  const factory ExercisePerformed({
    required String exerciseId,
    required String name,
    required List<SetData> sets,
    @Default(0) int totalReps,
    @Default(0.0) double totalWeight,
    @Default(0) int restTimeSeconds,
  }) = _ExercisePerformed;

  factory ExercisePerformed.fromJson(Map<String, dynamic> json) => _$ExercisePerformedFromJson(json);
}

@freezed
class SetData with _$SetData {
  const factory SetData({
    required int reps,
    @Default(0.0) double weight,
    @Default(0.0) double distance, // for cardio
    @Default(0) int durationSeconds,
    @Default(0) int rpe, // Rate of Perceived Exertion 1-10
    @Default(false) bool isWarmup,
    @Default(false) bool isDropset,
  }) = _SetData;

  factory SetData.fromJson(Map<String, dynamic> json) => _$SetDataFromJson(json);
}

@freezed
class BodyMeasurement with _$BodyMeasurement {
  const factory BodyMeasurement({
    required String id,
    required DateTime date,
    @Default(0.0) double weight,
    @Default(0.0) double bodyFat,
    @Default(0.0) double muscleMass,
    @Default(0.0) double waist,
    @Default(0.0) double chest,
    @Default(0.0) double arms,
    @Default(0.0) double thighs,
    @Default(0.0) double hips,
    @Default(0) int restingHeartRate,
    @Default(0) int bloodPressureSystolic,
    @Default(0) int bloodPressureDiastolic,
  }) = _BodyMeasurement;

  factory BodyMeasurement.fromJson(Map<String, dynamic> json) => _$BodyMeasurementFromJson(json);
}
