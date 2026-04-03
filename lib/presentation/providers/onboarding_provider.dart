import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingState {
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

  OnboardingState({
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
  });

  OnboardingState copyWith({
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
  }) {
    return OnboardingState(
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
    );
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState());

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
}
