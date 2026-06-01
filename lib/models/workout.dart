import 'package:flutter/foundation.dart';

@immutable
class Workout {
  final String id;
  final String title;
  final String description;
  final int minutes;
  final String imageUrl;

  const Workout({
    required this.id,
    required this.title,
    required this.description,
    required this.minutes,
    required this.imageUrl,
  });
}

