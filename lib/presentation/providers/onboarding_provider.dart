import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingState {
  final String name;
  final String gender;
  final int age;
  final int height;
  final String goal;
  final String bodyType;
  final List<String> focusAreas;
  final String experience;
  final String fitnessLevel;
  final String walkingHours;
  final String kneePain;
  final List<String> badHabits;
  final String sleepHours;
  final List<String> motivations;
  final List<String> locations;
  final String commitment;
  final String workoutLength;
  final List<String> trainingDays;
  final bool remindersEnabled;
  final List<String> foodTypes;
  final bool tiredAtLunchtime;

  OnboardingState({
    this.name = '',
    this.gender = '',
    this.age = 0,
    this.height = 0,
    this.goal = '',
    this.bodyType = '',
    this.focusAreas = const [],
    this.experience = '',
    this.fitnessLevel = '',
    this.walkingHours = '',
    this.kneePain = '',
    this.badHabits = const [],
    this.sleepHours = '',
    this.motivations = const [],
    this.locations = const [],
    this.commitment = '',
    this.workoutLength = '',
    this.trainingDays = const [],
    this.remindersEnabled = true,
    this.foodTypes = const [],
    this.tiredAtLunchtime = false,
  });

  OnboardingState copyWith({
    String? name,
    String? gender,
    int? age,
    int? height,
    String? goal,
    String? bodyType,
    List<String>? focusAreas,
    String? experience,
    String? fitnessLevel,
    String? walkingHours,
    String? kneePain,
    List<String>? badHabits,
    String? sleepHours,
    List<String>? motivations,
    List<String>? locations,
    String? commitment,
    String? workoutLength,
    List<String>? trainingDays,
    bool? remindersEnabled,
    List<String>? foodTypes,
    bool? tiredAtLunchtime,
  }) {
    return OnboardingState(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      goal: goal ?? this.goal,
      bodyType: bodyType ?? this.bodyType,
      focusAreas: focusAreas ?? this.focusAreas,
      experience: experience ?? this.experience,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      walkingHours: walkingHours ?? this.walkingHours,
      kneePain: kneePain ?? this.kneePain,
      badHabits: badHabits ?? this.badHabits,
      sleepHours: sleepHours ?? this.sleepHours,
      motivations: motivations ?? this.motivations,
      locations: locations ?? this.locations,
      commitment: commitment ?? this.commitment,
      workoutLength: workoutLength ?? this.workoutLength,
      trainingDays: trainingDays ?? this.trainingDays,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      foodTypes: foodTypes ?? this.foodTypes,
      tiredAtLunchtime: tiredAtLunchtime ?? this.tiredAtLunchtime,
    );
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState());

  void setName(String n) => state = state.copyWith(name: n);
  void setGender(String g) => state = state.copyWith(gender: g);
  void setAge(int a) => state = state.copyWith(age: a);
  void setHeight(int h) => state = state.copyWith(height: h);
  void setGoal(String g) => state = state.copyWith(goal: g);
  void setBodyType(String b) => state = state.copyWith(bodyType: b);
  void toggleFocusArea(String f) {
    if (state.focusAreas.contains(f)) {
      state = state.copyWith(focusAreas: state.focusAreas.where((x) => x != f).toList());
    } else {
      state = state.copyWith(focusAreas: [...state.focusAreas, f]);
    }
  }
  void setExperience(String e) => state = state.copyWith(experience: e);
  void setFitnessLevel(String f) => state = state.copyWith(fitnessLevel: f);
  void setWalkingHours(String w) => state = state.copyWith(walkingHours: w);
  void setKneePain(String k) => state = state.copyWith(kneePain: k);
  
  void toggleBadHabit(String h) {
    if (state.badHabits.contains(h)) {
      state = state.copyWith(badHabits: state.badHabits.where((x) => x != h).toList());
    } else {
      state = state.copyWith(badHabits: [...state.badHabits, h]);
    }
  }
  void setSleepHours(String s) => state = state.copyWith(sleepHours: s);
  
  void toggleMotivation(String m) {
    if (state.motivations.contains(m)) {
      state = state.copyWith(motivations: state.motivations.where((x) => x != m).toList());
    } else {
      state = state.copyWith(motivations: [...state.motivations, m]);
    }
  }

  void toggleLocation(String l) {
    if (state.locations.contains(l)) {
      state = state.copyWith(locations: state.locations.where((x) => x != l).toList());
    } else {
      state = state.copyWith(locations: [...state.locations, l]);
    }
  }
  
  void setCommitment(String c) => state = state.copyWith(commitment: c);
  void setWorkoutLength(String w) => state = state.copyWith(workoutLength: w);
  void setTrainingDays(List<String> days, bool reminders) => state = state.copyWith(
    trainingDays: days,
    remindersEnabled: reminders,
  );
  void setFoodTypes(List<String> types) => state = state.copyWith(foodTypes: types);
  void setTiredAtLunchtime(bool tired) => state = state.copyWith(tiredAtLunchtime: tired);
}
