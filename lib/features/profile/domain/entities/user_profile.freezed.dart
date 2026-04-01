// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) {
  return _UserProfile.fromJson(json);
}

/// @nodoc
mixin _$UserProfile {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt =>
      throw _privateConstructorUsedError; // Basic Demographics
  int get age => throw _privateConstructorUsedError;
  Gender get gender => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError; // in cm
  double get weight => throw _privateConstructorUsedError; // in kg
  BodyType get bodyType => throw _privateConstructorUsedError;
  FitnessLevel get fitnessLevel => throw _privateConstructorUsedError; // Goals
  List<FitnessGoal> get goals => throw _privateConstructorUsedError;
  String get primaryGoal =>
      throw _privateConstructorUsedError; // Physical Attributes
  List<String> get targetMuscleGroups => throw _privateConstructorUsedError;
  List<String> get availableEquipment => throw _privateConstructorUsedError;
  int get workoutDurationMinutes =>
      throw _privateConstructorUsedError; // preferred workout duration
  int get weeklyWorkoutDays =>
      throw _privateConstructorUsedError; // Health Metrics
  double get bmi => throw _privateConstructorUsedError;
  double get bodyFatPercentage => throw _privateConstructorUsedError;
  int get restingHeartRate => throw _privateConstructorUsedError;
  List<String> get injuries => throw _privateConstructorUsedError;
  List<String> get medicalConditions =>
      throw _privateConstructorUsedError; // Preferences
  bool get notificationsEnabled => throw _privateConstructorUsedError;
  bool get darkMode => throw _privateConstructorUsedError;
  String get preferredLanguage => throw _privateConstructorUsedError;
  String get measurementSystem =>
      throw _privateConstructorUsedError; // metric or imperial
// Membership
  MembershipType get membershipType => throw _privateConstructorUsedError;
  DateTime? get membershipExpiry => throw _privateConstructorUsedError;
  bool get autoRenewMembership =>
      throw _privateConstructorUsedError; // AI Bot Preferences
  bool get botEnabled => throw _privateConstructorUsedError;
  FriendlyBotPersonality get botPersonality =>
      throw _privateConstructorUsedError;
  List<String> get botPreferences =>
      throw _privateConstructorUsedError; // Progress Tracking
  List<ProgressPhoto> get progressPhotos => throw _privateConstructorUsedError;
  List<WorkoutSession> get workoutHistory => throw _privateConstructorUsedError;
  List<BodyMeasurement> get bodyMeasurements =>
      throw _privateConstructorUsedError; // Social
  bool get profilePublic => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  List<String> get achievements => throw _privateConstructorUsedError;
  int get streakDays => throw _privateConstructorUsedError; // App Settings
  bool get soundEnabled => throw _privateConstructorUsedError;
  bool get hapticFeedback => throw _privateConstructorUsedError;
  bool get autoPlayVideos => throw _privateConstructorUsedError;
  double get voiceSpeed => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
          UserProfile value, $Res Function(UserProfile) then) =
      _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      DateTime createdAt,
      DateTime updatedAt,
      int age,
      Gender gender,
      double height,
      double weight,
      BodyType bodyType,
      FitnessLevel fitnessLevel,
      List<FitnessGoal> goals,
      String primaryGoal,
      List<String> targetMuscleGroups,
      List<String> availableEquipment,
      int workoutDurationMinutes,
      int weeklyWorkoutDays,
      double bmi,
      double bodyFatPercentage,
      int restingHeartRate,
      List<String> injuries,
      List<String> medicalConditions,
      bool notificationsEnabled,
      bool darkMode,
      String preferredLanguage,
      String measurementSystem,
      MembershipType membershipType,
      DateTime? membershipExpiry,
      bool autoRenewMembership,
      bool botEnabled,
      FriendlyBotPersonality botPersonality,
      List<String> botPreferences,
      List<ProgressPhoto> progressPhotos,
      List<WorkoutSession> workoutHistory,
      List<BodyMeasurement> bodyMeasurements,
      bool profilePublic,
      String bio,
      List<String> achievements,
      int streakDays,
      bool soundEnabled,
      bool hapticFeedback,
      bool autoPlayVideos,
      double voiceSpeed});
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? age = null,
    Object? gender = null,
    Object? height = null,
    Object? weight = null,
    Object? bodyType = null,
    Object? fitnessLevel = null,
    Object? goals = null,
    Object? primaryGoal = null,
    Object? targetMuscleGroups = null,
    Object? availableEquipment = null,
    Object? workoutDurationMinutes = null,
    Object? weeklyWorkoutDays = null,
    Object? bmi = null,
    Object? bodyFatPercentage = null,
    Object? restingHeartRate = null,
    Object? injuries = null,
    Object? medicalConditions = null,
    Object? notificationsEnabled = null,
    Object? darkMode = null,
    Object? preferredLanguage = null,
    Object? measurementSystem = null,
    Object? membershipType = null,
    Object? membershipExpiry = freezed,
    Object? autoRenewMembership = null,
    Object? botEnabled = null,
    Object? botPersonality = null,
    Object? botPreferences = null,
    Object? progressPhotos = null,
    Object? workoutHistory = null,
    Object? bodyMeasurements = null,
    Object? profilePublic = null,
    Object? bio = null,
    Object? achievements = null,
    Object? streakDays = null,
    Object? soundEnabled = null,
    Object? hapticFeedback = null,
    Object? autoPlayVideos = null,
    Object? voiceSpeed = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      bodyType: null == bodyType
          ? _value.bodyType
          : bodyType // ignore: cast_nullable_to_non_nullable
              as BodyType,
      fitnessLevel: null == fitnessLevel
          ? _value.fitnessLevel
          : fitnessLevel // ignore: cast_nullable_to_non_nullable
              as FitnessLevel,
      goals: null == goals
          ? _value.goals
          : goals // ignore: cast_nullable_to_non_nullable
              as List<FitnessGoal>,
      primaryGoal: null == primaryGoal
          ? _value.primaryGoal
          : primaryGoal // ignore: cast_nullable_to_non_nullable
              as String,
      targetMuscleGroups: null == targetMuscleGroups
          ? _value.targetMuscleGroups
          : targetMuscleGroups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      availableEquipment: null == availableEquipment
          ? _value.availableEquipment
          : availableEquipment // ignore: cast_nullable_to_non_nullable
              as List<String>,
      workoutDurationMinutes: null == workoutDurationMinutes
          ? _value.workoutDurationMinutes
          : workoutDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyWorkoutDays: null == weeklyWorkoutDays
          ? _value.weeklyWorkoutDays
          : weeklyWorkoutDays // ignore: cast_nullable_to_non_nullable
              as int,
      bmi: null == bmi
          ? _value.bmi
          : bmi // ignore: cast_nullable_to_non_nullable
              as double,
      bodyFatPercentage: null == bodyFatPercentage
          ? _value.bodyFatPercentage
          : bodyFatPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      restingHeartRate: null == restingHeartRate
          ? _value.restingHeartRate
          : restingHeartRate // ignore: cast_nullable_to_non_nullable
              as int,
      injuries: null == injuries
          ? _value.injuries
          : injuries // ignore: cast_nullable_to_non_nullable
              as List<String>,
      medicalConditions: null == medicalConditions
          ? _value.medicalConditions
          : medicalConditions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      darkMode: null == darkMode
          ? _value.darkMode
          : darkMode // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      measurementSystem: null == measurementSystem
          ? _value.measurementSystem
          : measurementSystem // ignore: cast_nullable_to_non_nullable
              as String,
      membershipType: null == membershipType
          ? _value.membershipType
          : membershipType // ignore: cast_nullable_to_non_nullable
              as MembershipType,
      membershipExpiry: freezed == membershipExpiry
          ? _value.membershipExpiry
          : membershipExpiry // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      autoRenewMembership: null == autoRenewMembership
          ? _value.autoRenewMembership
          : autoRenewMembership // ignore: cast_nullable_to_non_nullable
              as bool,
      botEnabled: null == botEnabled
          ? _value.botEnabled
          : botEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      botPersonality: null == botPersonality
          ? _value.botPersonality
          : botPersonality // ignore: cast_nullable_to_non_nullable
              as FriendlyBotPersonality,
      botPreferences: null == botPreferences
          ? _value.botPreferences
          : botPreferences // ignore: cast_nullable_to_non_nullable
              as List<String>,
      progressPhotos: null == progressPhotos
          ? _value.progressPhotos
          : progressPhotos // ignore: cast_nullable_to_non_nullable
              as List<ProgressPhoto>,
      workoutHistory: null == workoutHistory
          ? _value.workoutHistory
          : workoutHistory // ignore: cast_nullable_to_non_nullable
              as List<WorkoutSession>,
      bodyMeasurements: null == bodyMeasurements
          ? _value.bodyMeasurements
          : bodyMeasurements // ignore: cast_nullable_to_non_nullable
              as List<BodyMeasurement>,
      profilePublic: null == profilePublic
          ? _value.profilePublic
          : profilePublic // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      achievements: null == achievements
          ? _value.achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      soundEnabled: null == soundEnabled
          ? _value.soundEnabled
          : soundEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      hapticFeedback: null == hapticFeedback
          ? _value.hapticFeedback
          : hapticFeedback // ignore: cast_nullable_to_non_nullable
              as bool,
      autoPlayVideos: null == autoPlayVideos
          ? _value.autoPlayVideos
          : autoPlayVideos // ignore: cast_nullable_to_non_nullable
              as bool,
      voiceSpeed: null == voiceSpeed
          ? _value.voiceSpeed
          : voiceSpeed // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
          _$UserProfileImpl value, $Res Function(_$UserProfileImpl) then) =
      __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      DateTime createdAt,
      DateTime updatedAt,
      int age,
      Gender gender,
      double height,
      double weight,
      BodyType bodyType,
      FitnessLevel fitnessLevel,
      List<FitnessGoal> goals,
      String primaryGoal,
      List<String> targetMuscleGroups,
      List<String> availableEquipment,
      int workoutDurationMinutes,
      int weeklyWorkoutDays,
      double bmi,
      double bodyFatPercentage,
      int restingHeartRate,
      List<String> injuries,
      List<String> medicalConditions,
      bool notificationsEnabled,
      bool darkMode,
      String preferredLanguage,
      String measurementSystem,
      MembershipType membershipType,
      DateTime? membershipExpiry,
      bool autoRenewMembership,
      bool botEnabled,
      FriendlyBotPersonality botPersonality,
      List<String> botPreferences,
      List<ProgressPhoto> progressPhotos,
      List<WorkoutSession> workoutHistory,
      List<BodyMeasurement> bodyMeasurements,
      bool profilePublic,
      String bio,
      List<String> achievements,
      int streakDays,
      bool soundEnabled,
      bool hapticFeedback,
      bool autoPlayVideos,
      double voiceSpeed});
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
      _$UserProfileImpl _value, $Res Function(_$UserProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? age = null,
    Object? gender = null,
    Object? height = null,
    Object? weight = null,
    Object? bodyType = null,
    Object? fitnessLevel = null,
    Object? goals = null,
    Object? primaryGoal = null,
    Object? targetMuscleGroups = null,
    Object? availableEquipment = null,
    Object? workoutDurationMinutes = null,
    Object? weeklyWorkoutDays = null,
    Object? bmi = null,
    Object? bodyFatPercentage = null,
    Object? restingHeartRate = null,
    Object? injuries = null,
    Object? medicalConditions = null,
    Object? notificationsEnabled = null,
    Object? darkMode = null,
    Object? preferredLanguage = null,
    Object? measurementSystem = null,
    Object? membershipType = null,
    Object? membershipExpiry = freezed,
    Object? autoRenewMembership = null,
    Object? botEnabled = null,
    Object? botPersonality = null,
    Object? botPreferences = null,
    Object? progressPhotos = null,
    Object? workoutHistory = null,
    Object? bodyMeasurements = null,
    Object? profilePublic = null,
    Object? bio = null,
    Object? achievements = null,
    Object? streakDays = null,
    Object? soundEnabled = null,
    Object? hapticFeedback = null,
    Object? autoPlayVideos = null,
    Object? voiceSpeed = null,
  }) {
    return _then(_$UserProfileImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      bodyType: null == bodyType
          ? _value.bodyType
          : bodyType // ignore: cast_nullable_to_non_nullable
              as BodyType,
      fitnessLevel: null == fitnessLevel
          ? _value.fitnessLevel
          : fitnessLevel // ignore: cast_nullable_to_non_nullable
              as FitnessLevel,
      goals: null == goals
          ? _value._goals
          : goals // ignore: cast_nullable_to_non_nullable
              as List<FitnessGoal>,
      primaryGoal: null == primaryGoal
          ? _value.primaryGoal
          : primaryGoal // ignore: cast_nullable_to_non_nullable
              as String,
      targetMuscleGroups: null == targetMuscleGroups
          ? _value._targetMuscleGroups
          : targetMuscleGroups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      availableEquipment: null == availableEquipment
          ? _value._availableEquipment
          : availableEquipment // ignore: cast_nullable_to_non_nullable
              as List<String>,
      workoutDurationMinutes: null == workoutDurationMinutes
          ? _value.workoutDurationMinutes
          : workoutDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyWorkoutDays: null == weeklyWorkoutDays
          ? _value.weeklyWorkoutDays
          : weeklyWorkoutDays // ignore: cast_nullable_to_non_nullable
              as int,
      bmi: null == bmi
          ? _value.bmi
          : bmi // ignore: cast_nullable_to_non_nullable
              as double,
      bodyFatPercentage: null == bodyFatPercentage
          ? _value.bodyFatPercentage
          : bodyFatPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      restingHeartRate: null == restingHeartRate
          ? _value.restingHeartRate
          : restingHeartRate // ignore: cast_nullable_to_non_nullable
              as int,
      injuries: null == injuries
          ? _value._injuries
          : injuries // ignore: cast_nullable_to_non_nullable
              as List<String>,
      medicalConditions: null == medicalConditions
          ? _value._medicalConditions
          : medicalConditions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      darkMode: null == darkMode
          ? _value.darkMode
          : darkMode // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      measurementSystem: null == measurementSystem
          ? _value.measurementSystem
          : measurementSystem // ignore: cast_nullable_to_non_nullable
              as String,
      membershipType: null == membershipType
          ? _value.membershipType
          : membershipType // ignore: cast_nullable_to_non_nullable
              as MembershipType,
      membershipExpiry: freezed == membershipExpiry
          ? _value.membershipExpiry
          : membershipExpiry // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      autoRenewMembership: null == autoRenewMembership
          ? _value.autoRenewMembership
          : autoRenewMembership // ignore: cast_nullable_to_non_nullable
              as bool,
      botEnabled: null == botEnabled
          ? _value.botEnabled
          : botEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      botPersonality: null == botPersonality
          ? _value.botPersonality
          : botPersonality // ignore: cast_nullable_to_non_nullable
              as FriendlyBotPersonality,
      botPreferences: null == botPreferences
          ? _value._botPreferences
          : botPreferences // ignore: cast_nullable_to_non_nullable
              as List<String>,
      progressPhotos: null == progressPhotos
          ? _value._progressPhotos
          : progressPhotos // ignore: cast_nullable_to_non_nullable
              as List<ProgressPhoto>,
      workoutHistory: null == workoutHistory
          ? _value._workoutHistory
          : workoutHistory // ignore: cast_nullable_to_non_nullable
              as List<WorkoutSession>,
      bodyMeasurements: null == bodyMeasurements
          ? _value._bodyMeasurements
          : bodyMeasurements // ignore: cast_nullable_to_non_nullable
              as List<BodyMeasurement>,
      profilePublic: null == profilePublic
          ? _value.profilePublic
          : profilePublic // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      achievements: null == achievements
          ? _value._achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      soundEnabled: null == soundEnabled
          ? _value.soundEnabled
          : soundEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      hapticFeedback: null == hapticFeedback
          ? _value.hapticFeedback
          : hapticFeedback // ignore: cast_nullable_to_non_nullable
              as bool,
      autoPlayVideos: null == autoPlayVideos
          ? _value.autoPlayVideos
          : autoPlayVideos // ignore: cast_nullable_to_non_nullable
              as bool,
      voiceSpeed: null == voiceSpeed
          ? _value.voiceSpeed
          : voiceSpeed // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileImpl implements _UserProfile {
  const _$UserProfileImpl(
      {required this.id,
      required this.name,
      required this.email,
      required this.createdAt,
      required this.updatedAt,
      required this.age,
      required this.gender,
      required this.height,
      required this.weight,
      required this.bodyType,
      required this.fitnessLevel,
      required final List<FitnessGoal> goals,
      required this.primaryGoal,
      final List<String> targetMuscleGroups = const [],
      final List<String> availableEquipment = const [],
      this.workoutDurationMinutes = 30,
      this.weeklyWorkoutDays = 3,
      this.bmi = 0.0,
      this.bodyFatPercentage = 0.0,
      this.restingHeartRate = 0,
      final List<String> injuries = const [],
      final List<String> medicalConditions = const [],
      this.notificationsEnabled = false,
      this.darkMode = true,
      this.preferredLanguage = 'en',
      this.measurementSystem = 'metric',
      this.membershipType = MembershipType.free,
      this.membershipExpiry,
      this.autoRenewMembership = false,
      this.botEnabled = true,
      this.botPersonality = FriendlyBotPersonality.friendly,
      final List<String> botPreferences = const [],
      final List<ProgressPhoto> progressPhotos = const [],
      final List<WorkoutSession> workoutHistory = const [],
      final List<BodyMeasurement> bodyMeasurements = const [],
      this.profilePublic = false,
      this.bio = '',
      final List<String> achievements = const [],
      this.streakDays = 0,
      this.soundEnabled = true,
      this.hapticFeedback = true,
      this.autoPlayVideos = true,
      this.voiceSpeed = 0.8})
      : _goals = goals,
        _targetMuscleGroups = targetMuscleGroups,
        _availableEquipment = availableEquipment,
        _injuries = injuries,
        _medicalConditions = medicalConditions,
        _botPreferences = botPreferences,
        _progressPhotos = progressPhotos,
        _workoutHistory = workoutHistory,
        _bodyMeasurements = bodyMeasurements,
        _achievements = achievements;

  factory _$UserProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
// Basic Demographics
  @override
  final int age;
  @override
  final Gender gender;
  @override
  final double height;
// in cm
  @override
  final double weight;
// in kg
  @override
  final BodyType bodyType;
  @override
  final FitnessLevel fitnessLevel;
// Goals
  final List<FitnessGoal> _goals;
// Goals
  @override
  List<FitnessGoal> get goals {
    if (_goals is EqualUnmodifiableListView) return _goals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_goals);
  }

  @override
  final String primaryGoal;
// Physical Attributes
  final List<String> _targetMuscleGroups;
// Physical Attributes
  @override
  @JsonKey()
  List<String> get targetMuscleGroups {
    if (_targetMuscleGroups is EqualUnmodifiableListView)
      return _targetMuscleGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetMuscleGroups);
  }

  final List<String> _availableEquipment;
  @override
  @JsonKey()
  List<String> get availableEquipment {
    if (_availableEquipment is EqualUnmodifiableListView)
      return _availableEquipment;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableEquipment);
  }

  @override
  @JsonKey()
  final int workoutDurationMinutes;
// preferred workout duration
  @override
  @JsonKey()
  final int weeklyWorkoutDays;
// Health Metrics
  @override
  @JsonKey()
  final double bmi;
  @override
  @JsonKey()
  final double bodyFatPercentage;
  @override
  @JsonKey()
  final int restingHeartRate;
  final List<String> _injuries;
  @override
  @JsonKey()
  List<String> get injuries {
    if (_injuries is EqualUnmodifiableListView) return _injuries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_injuries);
  }

  final List<String> _medicalConditions;
  @override
  @JsonKey()
  List<String> get medicalConditions {
    if (_medicalConditions is EqualUnmodifiableListView)
      return _medicalConditions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_medicalConditions);
  }

// Preferences
  @override
  @JsonKey()
  final bool notificationsEnabled;
  @override
  @JsonKey()
  final bool darkMode;
  @override
  @JsonKey()
  final String preferredLanguage;
  @override
  @JsonKey()
  final String measurementSystem;
// metric or imperial
// Membership
  @override
  @JsonKey()
  final MembershipType membershipType;
  @override
  final DateTime? membershipExpiry;
  @override
  @JsonKey()
  final bool autoRenewMembership;
// AI Bot Preferences
  @override
  @JsonKey()
  final bool botEnabled;
  @override
  @JsonKey()
  final FriendlyBotPersonality botPersonality;
  final List<String> _botPreferences;
  @override
  @JsonKey()
  List<String> get botPreferences {
    if (_botPreferences is EqualUnmodifiableListView) return _botPreferences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_botPreferences);
  }

// Progress Tracking
  final List<ProgressPhoto> _progressPhotos;
// Progress Tracking
  @override
  @JsonKey()
  List<ProgressPhoto> get progressPhotos {
    if (_progressPhotos is EqualUnmodifiableListView) return _progressPhotos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_progressPhotos);
  }

  final List<WorkoutSession> _workoutHistory;
  @override
  @JsonKey()
  List<WorkoutSession> get workoutHistory {
    if (_workoutHistory is EqualUnmodifiableListView) return _workoutHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_workoutHistory);
  }

  final List<BodyMeasurement> _bodyMeasurements;
  @override
  @JsonKey()
  List<BodyMeasurement> get bodyMeasurements {
    if (_bodyMeasurements is EqualUnmodifiableListView)
      return _bodyMeasurements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bodyMeasurements);
  }

// Social
  @override
  @JsonKey()
  final bool profilePublic;
  @override
  @JsonKey()
  final String bio;
  final List<String> _achievements;
  @override
  @JsonKey()
  List<String> get achievements {
    if (_achievements is EqualUnmodifiableListView) return _achievements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_achievements);
  }

  @override
  @JsonKey()
  final int streakDays;
// App Settings
  @override
  @JsonKey()
  final bool soundEnabled;
  @override
  @JsonKey()
  final bool hapticFeedback;
  @override
  @JsonKey()
  final bool autoPlayVideos;
  @override
  @JsonKey()
  final double voiceSpeed;

  @override
  String toString() {
    return 'UserProfile(id: $id, name: $name, email: $email, createdAt: $createdAt, updatedAt: $updatedAt, age: $age, gender: $gender, height: $height, weight: $weight, bodyType: $bodyType, fitnessLevel: $fitnessLevel, goals: $goals, primaryGoal: $primaryGoal, targetMuscleGroups: $targetMuscleGroups, availableEquipment: $availableEquipment, workoutDurationMinutes: $workoutDurationMinutes, weeklyWorkoutDays: $weeklyWorkoutDays, bmi: $bmi, bodyFatPercentage: $bodyFatPercentage, restingHeartRate: $restingHeartRate, injuries: $injuries, medicalConditions: $medicalConditions, notificationsEnabled: $notificationsEnabled, darkMode: $darkMode, preferredLanguage: $preferredLanguage, measurementSystem: $measurementSystem, membershipType: $membershipType, membershipExpiry: $membershipExpiry, autoRenewMembership: $autoRenewMembership, botEnabled: $botEnabled, botPersonality: $botPersonality, botPreferences: $botPreferences, progressPhotos: $progressPhotos, workoutHistory: $workoutHistory, bodyMeasurements: $bodyMeasurements, profilePublic: $profilePublic, bio: $bio, achievements: $achievements, streakDays: $streakDays, soundEnabled: $soundEnabled, hapticFeedback: $hapticFeedback, autoPlayVideos: $autoPlayVideos, voiceSpeed: $voiceSpeed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.bodyType, bodyType) ||
                other.bodyType == bodyType) &&
            (identical(other.fitnessLevel, fitnessLevel) ||
                other.fitnessLevel == fitnessLevel) &&
            const DeepCollectionEquality().equals(other._goals, _goals) &&
            (identical(other.primaryGoal, primaryGoal) ||
                other.primaryGoal == primaryGoal) &&
            const DeepCollectionEquality()
                .equals(other._targetMuscleGroups, _targetMuscleGroups) &&
            const DeepCollectionEquality()
                .equals(other._availableEquipment, _availableEquipment) &&
            (identical(other.workoutDurationMinutes, workoutDurationMinutes) ||
                other.workoutDurationMinutes == workoutDurationMinutes) &&
            (identical(other.weeklyWorkoutDays, weeklyWorkoutDays) ||
                other.weeklyWorkoutDays == weeklyWorkoutDays) &&
            (identical(other.bmi, bmi) || other.bmi == bmi) &&
            (identical(other.bodyFatPercentage, bodyFatPercentage) ||
                other.bodyFatPercentage == bodyFatPercentage) &&
            (identical(other.restingHeartRate, restingHeartRate) ||
                other.restingHeartRate == restingHeartRate) &&
            const DeepCollectionEquality().equals(other._injuries, _injuries) &&
            const DeepCollectionEquality()
                .equals(other._medicalConditions, _medicalConditions) &&
            (identical(other.notificationsEnabled, notificationsEnabled) ||
                other.notificationsEnabled == notificationsEnabled) &&
            (identical(other.darkMode, darkMode) ||
                other.darkMode == darkMode) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage) &&
            (identical(other.measurementSystem, measurementSystem) ||
                other.measurementSystem == measurementSystem) &&
            (identical(other.membershipType, membershipType) ||
                other.membershipType == membershipType) &&
            (identical(other.membershipExpiry, membershipExpiry) ||
                other.membershipExpiry == membershipExpiry) &&
            (identical(other.autoRenewMembership, autoRenewMembership) ||
                other.autoRenewMembership == autoRenewMembership) &&
            (identical(other.botEnabled, botEnabled) ||
                other.botEnabled == botEnabled) &&
            (identical(other.botPersonality, botPersonality) ||
                other.botPersonality == botPersonality) &&
            const DeepCollectionEquality()
                .equals(other._botPreferences, _botPreferences) &&
            const DeepCollectionEquality()
                .equals(other._progressPhotos, _progressPhotos) &&
            const DeepCollectionEquality()
                .equals(other._workoutHistory, _workoutHistory) &&
            const DeepCollectionEquality()
                .equals(other._bodyMeasurements, _bodyMeasurements) &&
            (identical(other.profilePublic, profilePublic) ||
                other.profilePublic == profilePublic) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality()
                .equals(other._achievements, _achievements) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.soundEnabled, soundEnabled) ||
                other.soundEnabled == soundEnabled) &&
            (identical(other.hapticFeedback, hapticFeedback) ||
                other.hapticFeedback == hapticFeedback) &&
            (identical(other.autoPlayVideos, autoPlayVideos) ||
                other.autoPlayVideos == autoPlayVideos) &&
            (identical(other.voiceSpeed, voiceSpeed) ||
                other.voiceSpeed == voiceSpeed));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        email,
        createdAt,
        updatedAt,
        age,
        gender,
        height,
        weight,
        bodyType,
        fitnessLevel,
        const DeepCollectionEquality().hash(_goals),
        primaryGoal,
        const DeepCollectionEquality().hash(_targetMuscleGroups),
        const DeepCollectionEquality().hash(_availableEquipment),
        workoutDurationMinutes,
        weeklyWorkoutDays,
        bmi,
        bodyFatPercentage,
        restingHeartRate,
        const DeepCollectionEquality().hash(_injuries),
        const DeepCollectionEquality().hash(_medicalConditions),
        notificationsEnabled,
        darkMode,
        preferredLanguage,
        measurementSystem,
        membershipType,
        membershipExpiry,
        autoRenewMembership,
        botEnabled,
        botPersonality,
        const DeepCollectionEquality().hash(_botPreferences),
        const DeepCollectionEquality().hash(_progressPhotos),
        const DeepCollectionEquality().hash(_workoutHistory),
        const DeepCollectionEquality().hash(_bodyMeasurements),
        profilePublic,
        bio,
        const DeepCollectionEquality().hash(_achievements),
        streakDays,
        soundEnabled,
        hapticFeedback,
        autoPlayVideos,
        voiceSpeed
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileImplToJson(
      this,
    );
  }
}

abstract class _UserProfile implements UserProfile {
  const factory _UserProfile(
      {required final String id,
      required final String name,
      required final String email,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final int age,
      required final Gender gender,
      required final double height,
      required final double weight,
      required final BodyType bodyType,
      required final FitnessLevel fitnessLevel,
      required final List<FitnessGoal> goals,
      required final String primaryGoal,
      final List<String> targetMuscleGroups,
      final List<String> availableEquipment,
      final int workoutDurationMinutes,
      final int weeklyWorkoutDays,
      final double bmi,
      final double bodyFatPercentage,
      final int restingHeartRate,
      final List<String> injuries,
      final List<String> medicalConditions,
      final bool notificationsEnabled,
      final bool darkMode,
      final String preferredLanguage,
      final String measurementSystem,
      final MembershipType membershipType,
      final DateTime? membershipExpiry,
      final bool autoRenewMembership,
      final bool botEnabled,
      final FriendlyBotPersonality botPersonality,
      final List<String> botPreferences,
      final List<ProgressPhoto> progressPhotos,
      final List<WorkoutSession> workoutHistory,
      final List<BodyMeasurement> bodyMeasurements,
      final bool profilePublic,
      final String bio,
      final List<String> achievements,
      final int streakDays,
      final bool soundEnabled,
      final bool hapticFeedback,
      final bool autoPlayVideos,
      final double voiceSpeed}) = _$UserProfileImpl;

  factory _UserProfile.fromJson(Map<String, dynamic> json) =
      _$UserProfileImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override // Basic Demographics
  int get age;
  @override
  Gender get gender;
  @override
  double get height;
  @override // in cm
  double get weight;
  @override // in kg
  BodyType get bodyType;
  @override
  FitnessLevel get fitnessLevel;
  @override // Goals
  List<FitnessGoal> get goals;
  @override
  String get primaryGoal;
  @override // Physical Attributes
  List<String> get targetMuscleGroups;
  @override
  List<String> get availableEquipment;
  @override
  int get workoutDurationMinutes;
  @override // preferred workout duration
  int get weeklyWorkoutDays;
  @override // Health Metrics
  double get bmi;
  @override
  double get bodyFatPercentage;
  @override
  int get restingHeartRate;
  @override
  List<String> get injuries;
  @override
  List<String> get medicalConditions;
  @override // Preferences
  bool get notificationsEnabled;
  @override
  bool get darkMode;
  @override
  String get preferredLanguage;
  @override
  String get measurementSystem;
  @override // metric or imperial
// Membership
  MembershipType get membershipType;
  @override
  DateTime? get membershipExpiry;
  @override
  bool get autoRenewMembership;
  @override // AI Bot Preferences
  bool get botEnabled;
  @override
  FriendlyBotPersonality get botPersonality;
  @override
  List<String> get botPreferences;
  @override // Progress Tracking
  List<ProgressPhoto> get progressPhotos;
  @override
  List<WorkoutSession> get workoutHistory;
  @override
  List<BodyMeasurement> get bodyMeasurements;
  @override // Social
  bool get profilePublic;
  @override
  String get bio;
  @override
  List<String> get achievements;
  @override
  int get streakDays;
  @override // App Settings
  bool get soundEnabled;
  @override
  bool get hapticFeedback;
  @override
  bool get autoPlayVideos;
  @override
  double get voiceSpeed;
  @override
  @JsonKey(ignore: true)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProgressPhoto _$ProgressPhotoFromJson(Map<String, dynamic> json) {
  return _ProgressPhoto.fromJson(json);
}

/// @nodoc
mixin _$ProgressPhoto {
  String get id => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  List<double> get measurements => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProgressPhotoCopyWith<ProgressPhoto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgressPhotoCopyWith<$Res> {
  factory $ProgressPhotoCopyWith(
          ProgressPhoto value, $Res Function(ProgressPhoto) then) =
      _$ProgressPhotoCopyWithImpl<$Res, ProgressPhoto>;
  @useResult
  $Res call(
      {String id,
      String imageUrl,
      DateTime date,
      String notes,
      List<double> measurements});
}

/// @nodoc
class _$ProgressPhotoCopyWithImpl<$Res, $Val extends ProgressPhoto>
    implements $ProgressPhotoCopyWith<$Res> {
  _$ProgressPhotoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? imageUrl = null,
    Object? date = null,
    Object? notes = null,
    Object? measurements = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
      measurements: null == measurements
          ? _value.measurements
          : measurements // ignore: cast_nullable_to_non_nullable
              as List<double>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgressPhotoImplCopyWith<$Res>
    implements $ProgressPhotoCopyWith<$Res> {
  factory _$$ProgressPhotoImplCopyWith(
          _$ProgressPhotoImpl value, $Res Function(_$ProgressPhotoImpl) then) =
      __$$ProgressPhotoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String imageUrl,
      DateTime date,
      String notes,
      List<double> measurements});
}

/// @nodoc
class __$$ProgressPhotoImplCopyWithImpl<$Res>
    extends _$ProgressPhotoCopyWithImpl<$Res, _$ProgressPhotoImpl>
    implements _$$ProgressPhotoImplCopyWith<$Res> {
  __$$ProgressPhotoImplCopyWithImpl(
      _$ProgressPhotoImpl _value, $Res Function(_$ProgressPhotoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? imageUrl = null,
    Object? date = null,
    Object? notes = null,
    Object? measurements = null,
  }) {
    return _then(_$ProgressPhotoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
      measurements: null == measurements
          ? _value._measurements
          : measurements // ignore: cast_nullable_to_non_nullable
              as List<double>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgressPhotoImpl implements _ProgressPhoto {
  const _$ProgressPhotoImpl(
      {required this.id,
      required this.imageUrl,
      required this.date,
      this.notes = '',
      final List<double> measurements = const []})
      : _measurements = measurements;

  factory _$ProgressPhotoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgressPhotoImplFromJson(json);

  @override
  final String id;
  @override
  final String imageUrl;
  @override
  final DateTime date;
  @override
  @JsonKey()
  final String notes;
  final List<double> _measurements;
  @override
  @JsonKey()
  List<double> get measurements {
    if (_measurements is EqualUnmodifiableListView) return _measurements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_measurements);
  }

  @override
  String toString() {
    return 'ProgressPhoto(id: $id, imageUrl: $imageUrl, date: $date, notes: $notes, measurements: $measurements)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgressPhotoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality()
                .equals(other._measurements, _measurements));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, imageUrl, date, notes,
      const DeepCollectionEquality().hash(_measurements));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgressPhotoImplCopyWith<_$ProgressPhotoImpl> get copyWith =>
      __$$ProgressPhotoImplCopyWithImpl<_$ProgressPhotoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgressPhotoImplToJson(
      this,
    );
  }
}

abstract class _ProgressPhoto implements ProgressPhoto {
  const factory _ProgressPhoto(
      {required final String id,
      required final String imageUrl,
      required final DateTime date,
      final String notes,
      final List<double> measurements}) = _$ProgressPhotoImpl;

  factory _ProgressPhoto.fromJson(Map<String, dynamic> json) =
      _$ProgressPhotoImpl.fromJson;

  @override
  String get id;
  @override
  String get imageUrl;
  @override
  DateTime get date;
  @override
  String get notes;
  @override
  List<double> get measurements;
  @override
  @JsonKey(ignore: true)
  _$$ProgressPhotoImplCopyWith<_$ProgressPhotoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkoutSession _$WorkoutSessionFromJson(Map<String, dynamic> json) {
  return _WorkoutSession.fromJson(json);
}

/// @nodoc
mixin _$WorkoutSession {
  String get id => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  List<ExercisePerformed> get exercises => throw _privateConstructorUsedError;
  int get totalCaloriesBurned => throw _privateConstructorUsedError;
  double get totalWeightLifted => throw _privateConstructorUsedError;
  List<String> get achievements => throw _privateConstructorUsedError;
  int get rating => throw _privateConstructorUsedError; // 1-5 stars
  String get notes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorkoutSessionCopyWith<WorkoutSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutSessionCopyWith<$Res> {
  factory $WorkoutSessionCopyWith(
          WorkoutSession value, $Res Function(WorkoutSession) then) =
      _$WorkoutSessionCopyWithImpl<$Res, WorkoutSession>;
  @useResult
  $Res call(
      {String id,
      DateTime date,
      Duration duration,
      List<ExercisePerformed> exercises,
      int totalCaloriesBurned,
      double totalWeightLifted,
      List<String> achievements,
      int rating,
      String notes});
}

/// @nodoc
class _$WorkoutSessionCopyWithImpl<$Res, $Val extends WorkoutSession>
    implements $WorkoutSessionCopyWith<$Res> {
  _$WorkoutSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? duration = null,
    Object? exercises = null,
    Object? totalCaloriesBurned = null,
    Object? totalWeightLifted = null,
    Object? achievements = null,
    Object? rating = null,
    Object? notes = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      exercises: null == exercises
          ? _value.exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<ExercisePerformed>,
      totalCaloriesBurned: null == totalCaloriesBurned
          ? _value.totalCaloriesBurned
          : totalCaloriesBurned // ignore: cast_nullable_to_non_nullable
              as int,
      totalWeightLifted: null == totalWeightLifted
          ? _value.totalWeightLifted
          : totalWeightLifted // ignore: cast_nullable_to_non_nullable
              as double,
      achievements: null == achievements
          ? _value.achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int,
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutSessionImplCopyWith<$Res>
    implements $WorkoutSessionCopyWith<$Res> {
  factory _$$WorkoutSessionImplCopyWith(_$WorkoutSessionImpl value,
          $Res Function(_$WorkoutSessionImpl) then) =
      __$$WorkoutSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime date,
      Duration duration,
      List<ExercisePerformed> exercises,
      int totalCaloriesBurned,
      double totalWeightLifted,
      List<String> achievements,
      int rating,
      String notes});
}

/// @nodoc
class __$$WorkoutSessionImplCopyWithImpl<$Res>
    extends _$WorkoutSessionCopyWithImpl<$Res, _$WorkoutSessionImpl>
    implements _$$WorkoutSessionImplCopyWith<$Res> {
  __$$WorkoutSessionImplCopyWithImpl(
      _$WorkoutSessionImpl _value, $Res Function(_$WorkoutSessionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? duration = null,
    Object? exercises = null,
    Object? totalCaloriesBurned = null,
    Object? totalWeightLifted = null,
    Object? achievements = null,
    Object? rating = null,
    Object? notes = null,
  }) {
    return _then(_$WorkoutSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      exercises: null == exercises
          ? _value._exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<ExercisePerformed>,
      totalCaloriesBurned: null == totalCaloriesBurned
          ? _value.totalCaloriesBurned
          : totalCaloriesBurned // ignore: cast_nullable_to_non_nullable
              as int,
      totalWeightLifted: null == totalWeightLifted
          ? _value.totalWeightLifted
          : totalWeightLifted // ignore: cast_nullable_to_non_nullable
              as double,
      achievements: null == achievements
          ? _value._achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int,
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutSessionImpl implements _WorkoutSession {
  const _$WorkoutSessionImpl(
      {required this.id,
      required this.date,
      required this.duration,
      required final List<ExercisePerformed> exercises,
      this.totalCaloriesBurned = 0,
      this.totalWeightLifted = 0.0,
      final List<String> achievements = const [],
      this.rating = 0,
      this.notes = ''})
      : _exercises = exercises,
        _achievements = achievements;

  factory _$WorkoutSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutSessionImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime date;
  @override
  final Duration duration;
  final List<ExercisePerformed> _exercises;
  @override
  List<ExercisePerformed> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  @JsonKey()
  final int totalCaloriesBurned;
  @override
  @JsonKey()
  final double totalWeightLifted;
  final List<String> _achievements;
  @override
  @JsonKey()
  List<String> get achievements {
    if (_achievements is EqualUnmodifiableListView) return _achievements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_achievements);
  }

  @override
  @JsonKey()
  final int rating;
// 1-5 stars
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'WorkoutSession(id: $id, date: $date, duration: $duration, exercises: $exercises, totalCaloriesBurned: $totalCaloriesBurned, totalWeightLifted: $totalWeightLifted, achievements: $achievements, rating: $rating, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality()
                .equals(other._exercises, _exercises) &&
            (identical(other.totalCaloriesBurned, totalCaloriesBurned) ||
                other.totalCaloriesBurned == totalCaloriesBurned) &&
            (identical(other.totalWeightLifted, totalWeightLifted) ||
                other.totalWeightLifted == totalWeightLifted) &&
            const DeepCollectionEquality()
                .equals(other._achievements, _achievements) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      date,
      duration,
      const DeepCollectionEquality().hash(_exercises),
      totalCaloriesBurned,
      totalWeightLifted,
      const DeepCollectionEquality().hash(_achievements),
      rating,
      notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutSessionImplCopyWith<_$WorkoutSessionImpl> get copyWith =>
      __$$WorkoutSessionImplCopyWithImpl<_$WorkoutSessionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutSessionImplToJson(
      this,
    );
  }
}

abstract class _WorkoutSession implements WorkoutSession {
  const factory _WorkoutSession(
      {required final String id,
      required final DateTime date,
      required final Duration duration,
      required final List<ExercisePerformed> exercises,
      final int totalCaloriesBurned,
      final double totalWeightLifted,
      final List<String> achievements,
      final int rating,
      final String notes}) = _$WorkoutSessionImpl;

  factory _WorkoutSession.fromJson(Map<String, dynamic> json) =
      _$WorkoutSessionImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get date;
  @override
  Duration get duration;
  @override
  List<ExercisePerformed> get exercises;
  @override
  int get totalCaloriesBurned;
  @override
  double get totalWeightLifted;
  @override
  List<String> get achievements;
  @override
  int get rating;
  @override // 1-5 stars
  String get notes;
  @override
  @JsonKey(ignore: true)
  _$$WorkoutSessionImplCopyWith<_$WorkoutSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExercisePerformed _$ExercisePerformedFromJson(Map<String, dynamic> json) {
  return _ExercisePerformed.fromJson(json);
}

/// @nodoc
mixin _$ExercisePerformed {
  String get exerciseId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<SetData> get sets => throw _privateConstructorUsedError;
  int get totalReps => throw _privateConstructorUsedError;
  double get totalWeight => throw _privateConstructorUsedError;
  int get restTimeSeconds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExercisePerformedCopyWith<ExercisePerformed> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExercisePerformedCopyWith<$Res> {
  factory $ExercisePerformedCopyWith(
          ExercisePerformed value, $Res Function(ExercisePerformed) then) =
      _$ExercisePerformedCopyWithImpl<$Res, ExercisePerformed>;
  @useResult
  $Res call(
      {String exerciseId,
      String name,
      List<SetData> sets,
      int totalReps,
      double totalWeight,
      int restTimeSeconds});
}

/// @nodoc
class _$ExercisePerformedCopyWithImpl<$Res, $Val extends ExercisePerformed>
    implements $ExercisePerformedCopyWith<$Res> {
  _$ExercisePerformedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? name = null,
    Object? sets = null,
    Object? totalReps = null,
    Object? totalWeight = null,
    Object? restTimeSeconds = null,
  }) {
    return _then(_value.copyWith(
      exerciseId: null == exerciseId
          ? _value.exerciseId
          : exerciseId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<SetData>,
      totalReps: null == totalReps
          ? _value.totalReps
          : totalReps // ignore: cast_nullable_to_non_nullable
              as int,
      totalWeight: null == totalWeight
          ? _value.totalWeight
          : totalWeight // ignore: cast_nullable_to_non_nullable
              as double,
      restTimeSeconds: null == restTimeSeconds
          ? _value.restTimeSeconds
          : restTimeSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExercisePerformedImplCopyWith<$Res>
    implements $ExercisePerformedCopyWith<$Res> {
  factory _$$ExercisePerformedImplCopyWith(_$ExercisePerformedImpl value,
          $Res Function(_$ExercisePerformedImpl) then) =
      __$$ExercisePerformedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String exerciseId,
      String name,
      List<SetData> sets,
      int totalReps,
      double totalWeight,
      int restTimeSeconds});
}

/// @nodoc
class __$$ExercisePerformedImplCopyWithImpl<$Res>
    extends _$ExercisePerformedCopyWithImpl<$Res, _$ExercisePerformedImpl>
    implements _$$ExercisePerformedImplCopyWith<$Res> {
  __$$ExercisePerformedImplCopyWithImpl(_$ExercisePerformedImpl _value,
      $Res Function(_$ExercisePerformedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? name = null,
    Object? sets = null,
    Object? totalReps = null,
    Object? totalWeight = null,
    Object? restTimeSeconds = null,
  }) {
    return _then(_$ExercisePerformedImpl(
      exerciseId: null == exerciseId
          ? _value.exerciseId
          : exerciseId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value._sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<SetData>,
      totalReps: null == totalReps
          ? _value.totalReps
          : totalReps // ignore: cast_nullable_to_non_nullable
              as int,
      totalWeight: null == totalWeight
          ? _value.totalWeight
          : totalWeight // ignore: cast_nullable_to_non_nullable
              as double,
      restTimeSeconds: null == restTimeSeconds
          ? _value.restTimeSeconds
          : restTimeSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExercisePerformedImpl implements _ExercisePerformed {
  const _$ExercisePerformedImpl(
      {required this.exerciseId,
      required this.name,
      required final List<SetData> sets,
      this.totalReps = 0,
      this.totalWeight = 0.0,
      this.restTimeSeconds = 0})
      : _sets = sets;

  factory _$ExercisePerformedImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExercisePerformedImplFromJson(json);

  @override
  final String exerciseId;
  @override
  final String name;
  final List<SetData> _sets;
  @override
  List<SetData> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  @JsonKey()
  final int totalReps;
  @override
  @JsonKey()
  final double totalWeight;
  @override
  @JsonKey()
  final int restTimeSeconds;

  @override
  String toString() {
    return 'ExercisePerformed(exerciseId: $exerciseId, name: $name, sets: $sets, totalReps: $totalReps, totalWeight: $totalWeight, restTimeSeconds: $restTimeSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExercisePerformedImpl &&
            (identical(other.exerciseId, exerciseId) ||
                other.exerciseId == exerciseId) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.totalReps, totalReps) ||
                other.totalReps == totalReps) &&
            (identical(other.totalWeight, totalWeight) ||
                other.totalWeight == totalWeight) &&
            (identical(other.restTimeSeconds, restTimeSeconds) ||
                other.restTimeSeconds == restTimeSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      exerciseId,
      name,
      const DeepCollectionEquality().hash(_sets),
      totalReps,
      totalWeight,
      restTimeSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExercisePerformedImplCopyWith<_$ExercisePerformedImpl> get copyWith =>
      __$$ExercisePerformedImplCopyWithImpl<_$ExercisePerformedImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExercisePerformedImplToJson(
      this,
    );
  }
}

abstract class _ExercisePerformed implements ExercisePerformed {
  const factory _ExercisePerformed(
      {required final String exerciseId,
      required final String name,
      required final List<SetData> sets,
      final int totalReps,
      final double totalWeight,
      final int restTimeSeconds}) = _$ExercisePerformedImpl;

  factory _ExercisePerformed.fromJson(Map<String, dynamic> json) =
      _$ExercisePerformedImpl.fromJson;

  @override
  String get exerciseId;
  @override
  String get name;
  @override
  List<SetData> get sets;
  @override
  int get totalReps;
  @override
  double get totalWeight;
  @override
  int get restTimeSeconds;
  @override
  @JsonKey(ignore: true)
  _$$ExercisePerformedImplCopyWith<_$ExercisePerformedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SetData _$SetDataFromJson(Map<String, dynamic> json) {
  return _SetData.fromJson(json);
}

/// @nodoc
mixin _$SetData {
  int get reps => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  double get distance => throw _privateConstructorUsedError; // for cardio
  int get durationSeconds => throw _privateConstructorUsedError;
  int get rpe =>
      throw _privateConstructorUsedError; // Rate of Perceived Exertion 1-10
  bool get isWarmup => throw _privateConstructorUsedError;
  bool get isDropset => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SetDataCopyWith<SetData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetDataCopyWith<$Res> {
  factory $SetDataCopyWith(SetData value, $Res Function(SetData) then) =
      _$SetDataCopyWithImpl<$Res, SetData>;
  @useResult
  $Res call(
      {int reps,
      double weight,
      double distance,
      int durationSeconds,
      int rpe,
      bool isWarmup,
      bool isDropset});
}

/// @nodoc
class _$SetDataCopyWithImpl<$Res, $Val extends SetData>
    implements $SetDataCopyWith<$Res> {
  _$SetDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reps = null,
    Object? weight = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? rpe = null,
    Object? isWarmup = null,
    Object? isDropset = null,
  }) {
    return _then(_value.copyWith(
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      rpe: null == rpe
          ? _value.rpe
          : rpe // ignore: cast_nullable_to_non_nullable
              as int,
      isWarmup: null == isWarmup
          ? _value.isWarmup
          : isWarmup // ignore: cast_nullable_to_non_nullable
              as bool,
      isDropset: null == isDropset
          ? _value.isDropset
          : isDropset // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SetDataImplCopyWith<$Res> implements $SetDataCopyWith<$Res> {
  factory _$$SetDataImplCopyWith(
          _$SetDataImpl value, $Res Function(_$SetDataImpl) then) =
      __$$SetDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int reps,
      double weight,
      double distance,
      int durationSeconds,
      int rpe,
      bool isWarmup,
      bool isDropset});
}

/// @nodoc
class __$$SetDataImplCopyWithImpl<$Res>
    extends _$SetDataCopyWithImpl<$Res, _$SetDataImpl>
    implements _$$SetDataImplCopyWith<$Res> {
  __$$SetDataImplCopyWithImpl(
      _$SetDataImpl _value, $Res Function(_$SetDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reps = null,
    Object? weight = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? rpe = null,
    Object? isWarmup = null,
    Object? isDropset = null,
  }) {
    return _then(_$SetDataImpl(
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      rpe: null == rpe
          ? _value.rpe
          : rpe // ignore: cast_nullable_to_non_nullable
              as int,
      isWarmup: null == isWarmup
          ? _value.isWarmup
          : isWarmup // ignore: cast_nullable_to_non_nullable
              as bool,
      isDropset: null == isDropset
          ? _value.isDropset
          : isDropset // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetDataImpl implements _SetData {
  const _$SetDataImpl(
      {required this.reps,
      this.weight = 0.0,
      this.distance = 0.0,
      this.durationSeconds = 0,
      this.rpe = 0,
      this.isWarmup = false,
      this.isDropset = false});

  factory _$SetDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetDataImplFromJson(json);

  @override
  final int reps;
  @override
  @JsonKey()
  final double weight;
  @override
  @JsonKey()
  final double distance;
// for cardio
  @override
  @JsonKey()
  final int durationSeconds;
  @override
  @JsonKey()
  final int rpe;
// Rate of Perceived Exertion 1-10
  @override
  @JsonKey()
  final bool isWarmup;
  @override
  @JsonKey()
  final bool isDropset;

  @override
  String toString() {
    return 'SetData(reps: $reps, weight: $weight, distance: $distance, durationSeconds: $durationSeconds, rpe: $rpe, isWarmup: $isWarmup, isDropset: $isDropset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetDataImpl &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.rpe, rpe) || other.rpe == rpe) &&
            (identical(other.isWarmup, isWarmup) ||
                other.isWarmup == isWarmup) &&
            (identical(other.isDropset, isDropset) ||
                other.isDropset == isDropset));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, reps, weight, distance,
      durationSeconds, rpe, isWarmup, isDropset);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetDataImplCopyWith<_$SetDataImpl> get copyWith =>
      __$$SetDataImplCopyWithImpl<_$SetDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetDataImplToJson(
      this,
    );
  }
}

abstract class _SetData implements SetData {
  const factory _SetData(
      {required final int reps,
      final double weight,
      final double distance,
      final int durationSeconds,
      final int rpe,
      final bool isWarmup,
      final bool isDropset}) = _$SetDataImpl;

  factory _SetData.fromJson(Map<String, dynamic> json) = _$SetDataImpl.fromJson;

  @override
  int get reps;
  @override
  double get weight;
  @override
  double get distance;
  @override // for cardio
  int get durationSeconds;
  @override
  int get rpe;
  @override // Rate of Perceived Exertion 1-10
  bool get isWarmup;
  @override
  bool get isDropset;
  @override
  @JsonKey(ignore: true)
  _$$SetDataImplCopyWith<_$SetDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BodyMeasurement _$BodyMeasurementFromJson(Map<String, dynamic> json) {
  return _BodyMeasurement.fromJson(json);
}

/// @nodoc
mixin _$BodyMeasurement {
  String get id => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  double get bodyFat => throw _privateConstructorUsedError;
  double get muscleMass => throw _privateConstructorUsedError;
  double get waist => throw _privateConstructorUsedError;
  double get chest => throw _privateConstructorUsedError;
  double get arms => throw _privateConstructorUsedError;
  double get thighs => throw _privateConstructorUsedError;
  double get hips => throw _privateConstructorUsedError;
  int get restingHeartRate => throw _privateConstructorUsedError;
  int get bloodPressureSystolic => throw _privateConstructorUsedError;
  int get bloodPressureDiastolic => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BodyMeasurementCopyWith<BodyMeasurement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BodyMeasurementCopyWith<$Res> {
  factory $BodyMeasurementCopyWith(
          BodyMeasurement value, $Res Function(BodyMeasurement) then) =
      _$BodyMeasurementCopyWithImpl<$Res, BodyMeasurement>;
  @useResult
  $Res call(
      {String id,
      DateTime date,
      double weight,
      double bodyFat,
      double muscleMass,
      double waist,
      double chest,
      double arms,
      double thighs,
      double hips,
      int restingHeartRate,
      int bloodPressureSystolic,
      int bloodPressureDiastolic});
}

/// @nodoc
class _$BodyMeasurementCopyWithImpl<$Res, $Val extends BodyMeasurement>
    implements $BodyMeasurementCopyWith<$Res> {
  _$BodyMeasurementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? weight = null,
    Object? bodyFat = null,
    Object? muscleMass = null,
    Object? waist = null,
    Object? chest = null,
    Object? arms = null,
    Object? thighs = null,
    Object? hips = null,
    Object? restingHeartRate = null,
    Object? bloodPressureSystolic = null,
    Object? bloodPressureDiastolic = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      bodyFat: null == bodyFat
          ? _value.bodyFat
          : bodyFat // ignore: cast_nullable_to_non_nullable
              as double,
      muscleMass: null == muscleMass
          ? _value.muscleMass
          : muscleMass // ignore: cast_nullable_to_non_nullable
              as double,
      waist: null == waist
          ? _value.waist
          : waist // ignore: cast_nullable_to_non_nullable
              as double,
      chest: null == chest
          ? _value.chest
          : chest // ignore: cast_nullable_to_non_nullable
              as double,
      arms: null == arms
          ? _value.arms
          : arms // ignore: cast_nullable_to_non_nullable
              as double,
      thighs: null == thighs
          ? _value.thighs
          : thighs // ignore: cast_nullable_to_non_nullable
              as double,
      hips: null == hips
          ? _value.hips
          : hips // ignore: cast_nullable_to_non_nullable
              as double,
      restingHeartRate: null == restingHeartRate
          ? _value.restingHeartRate
          : restingHeartRate // ignore: cast_nullable_to_non_nullable
              as int,
      bloodPressureSystolic: null == bloodPressureSystolic
          ? _value.bloodPressureSystolic
          : bloodPressureSystolic // ignore: cast_nullable_to_non_nullable
              as int,
      bloodPressureDiastolic: null == bloodPressureDiastolic
          ? _value.bloodPressureDiastolic
          : bloodPressureDiastolic // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BodyMeasurementImplCopyWith<$Res>
    implements $BodyMeasurementCopyWith<$Res> {
  factory _$$BodyMeasurementImplCopyWith(_$BodyMeasurementImpl value,
          $Res Function(_$BodyMeasurementImpl) then) =
      __$$BodyMeasurementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime date,
      double weight,
      double bodyFat,
      double muscleMass,
      double waist,
      double chest,
      double arms,
      double thighs,
      double hips,
      int restingHeartRate,
      int bloodPressureSystolic,
      int bloodPressureDiastolic});
}

/// @nodoc
class __$$BodyMeasurementImplCopyWithImpl<$Res>
    extends _$BodyMeasurementCopyWithImpl<$Res, _$BodyMeasurementImpl>
    implements _$$BodyMeasurementImplCopyWith<$Res> {
  __$$BodyMeasurementImplCopyWithImpl(
      _$BodyMeasurementImpl _value, $Res Function(_$BodyMeasurementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? weight = null,
    Object? bodyFat = null,
    Object? muscleMass = null,
    Object? waist = null,
    Object? chest = null,
    Object? arms = null,
    Object? thighs = null,
    Object? hips = null,
    Object? restingHeartRate = null,
    Object? bloodPressureSystolic = null,
    Object? bloodPressureDiastolic = null,
  }) {
    return _then(_$BodyMeasurementImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      bodyFat: null == bodyFat
          ? _value.bodyFat
          : bodyFat // ignore: cast_nullable_to_non_nullable
              as double,
      muscleMass: null == muscleMass
          ? _value.muscleMass
          : muscleMass // ignore: cast_nullable_to_non_nullable
              as double,
      waist: null == waist
          ? _value.waist
          : waist // ignore: cast_nullable_to_non_nullable
              as double,
      chest: null == chest
          ? _value.chest
          : chest // ignore: cast_nullable_to_non_nullable
              as double,
      arms: null == arms
          ? _value.arms
          : arms // ignore: cast_nullable_to_non_nullable
              as double,
      thighs: null == thighs
          ? _value.thighs
          : thighs // ignore: cast_nullable_to_non_nullable
              as double,
      hips: null == hips
          ? _value.hips
          : hips // ignore: cast_nullable_to_non_nullable
              as double,
      restingHeartRate: null == restingHeartRate
          ? _value.restingHeartRate
          : restingHeartRate // ignore: cast_nullable_to_non_nullable
              as int,
      bloodPressureSystolic: null == bloodPressureSystolic
          ? _value.bloodPressureSystolic
          : bloodPressureSystolic // ignore: cast_nullable_to_non_nullable
              as int,
      bloodPressureDiastolic: null == bloodPressureDiastolic
          ? _value.bloodPressureDiastolic
          : bloodPressureDiastolic // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BodyMeasurementImpl implements _BodyMeasurement {
  const _$BodyMeasurementImpl(
      {required this.id,
      required this.date,
      this.weight = 0.0,
      this.bodyFat = 0.0,
      this.muscleMass = 0.0,
      this.waist = 0.0,
      this.chest = 0.0,
      this.arms = 0.0,
      this.thighs = 0.0,
      this.hips = 0.0,
      this.restingHeartRate = 0,
      this.bloodPressureSystolic = 0,
      this.bloodPressureDiastolic = 0});

  factory _$BodyMeasurementImpl.fromJson(Map<String, dynamic> json) =>
      _$$BodyMeasurementImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime date;
  @override
  @JsonKey()
  final double weight;
  @override
  @JsonKey()
  final double bodyFat;
  @override
  @JsonKey()
  final double muscleMass;
  @override
  @JsonKey()
  final double waist;
  @override
  @JsonKey()
  final double chest;
  @override
  @JsonKey()
  final double arms;
  @override
  @JsonKey()
  final double thighs;
  @override
  @JsonKey()
  final double hips;
  @override
  @JsonKey()
  final int restingHeartRate;
  @override
  @JsonKey()
  final int bloodPressureSystolic;
  @override
  @JsonKey()
  final int bloodPressureDiastolic;

  @override
  String toString() {
    return 'BodyMeasurement(id: $id, date: $date, weight: $weight, bodyFat: $bodyFat, muscleMass: $muscleMass, waist: $waist, chest: $chest, arms: $arms, thighs: $thighs, hips: $hips, restingHeartRate: $restingHeartRate, bloodPressureSystolic: $bloodPressureSystolic, bloodPressureDiastolic: $bloodPressureDiastolic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BodyMeasurementImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.bodyFat, bodyFat) || other.bodyFat == bodyFat) &&
            (identical(other.muscleMass, muscleMass) ||
                other.muscleMass == muscleMass) &&
            (identical(other.waist, waist) || other.waist == waist) &&
            (identical(other.chest, chest) || other.chest == chest) &&
            (identical(other.arms, arms) || other.arms == arms) &&
            (identical(other.thighs, thighs) || other.thighs == thighs) &&
            (identical(other.hips, hips) || other.hips == hips) &&
            (identical(other.restingHeartRate, restingHeartRate) ||
                other.restingHeartRate == restingHeartRate) &&
            (identical(other.bloodPressureSystolic, bloodPressureSystolic) ||
                other.bloodPressureSystolic == bloodPressureSystolic) &&
            (identical(other.bloodPressureDiastolic, bloodPressureDiastolic) ||
                other.bloodPressureDiastolic == bloodPressureDiastolic));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      date,
      weight,
      bodyFat,
      muscleMass,
      waist,
      chest,
      arms,
      thighs,
      hips,
      restingHeartRate,
      bloodPressureSystolic,
      bloodPressureDiastolic);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BodyMeasurementImplCopyWith<_$BodyMeasurementImpl> get copyWith =>
      __$$BodyMeasurementImplCopyWithImpl<_$BodyMeasurementImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BodyMeasurementImplToJson(
      this,
    );
  }
}

abstract class _BodyMeasurement implements BodyMeasurement {
  const factory _BodyMeasurement(
      {required final String id,
      required final DateTime date,
      final double weight,
      final double bodyFat,
      final double muscleMass,
      final double waist,
      final double chest,
      final double arms,
      final double thighs,
      final double hips,
      final int restingHeartRate,
      final int bloodPressureSystolic,
      final int bloodPressureDiastolic}) = _$BodyMeasurementImpl;

  factory _BodyMeasurement.fromJson(Map<String, dynamic> json) =
      _$BodyMeasurementImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get date;
  @override
  double get weight;
  @override
  double get bodyFat;
  @override
  double get muscleMass;
  @override
  double get waist;
  @override
  double get chest;
  @override
  double get arms;
  @override
  double get thighs;
  @override
  double get hips;
  @override
  int get restingHeartRate;
  @override
  int get bloodPressureSystolic;
  @override
  int get bloodPressureDiastolic;
  @override
  @JsonKey(ignore: true)
  _$$BodyMeasurementImplCopyWith<_$BodyMeasurementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
