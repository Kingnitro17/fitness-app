import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingState {
  final String gender;
  final int age;
  final int height;
  final String goal;
  final String bodyType;
  final List<String> focusAreas;

  OnboardingState({
    this.gender = '',
    this.age = 0,
    this.height = 0,
    this.goal = '',
    this.bodyType = '',
    this.focusAreas = const [],
  });

  OnboardingState copyWith({
    String? gender,
    int? age,
    int? height,
    String? goal,
    String? bodyType,
    List<String>? focusAreas,
  }) {
    return OnboardingState(
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      goal: goal ?? this.goal,
      bodyType: bodyType ?? this.bodyType,
      focusAreas: focusAreas ?? this.focusAreas,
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
}
