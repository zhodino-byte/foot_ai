import 'package:equatable/equatable.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';

enum DrillDifficulty { easy, intermediate, hard }

class Drill extends Equatable {
  final String id;
  final String title;
  final String description;
  final DrillDifficulty difficulty;
  final int durationInMinutes;
  final FootballPosition position;
  final FocusArea focusArea;
  final List<String> steps;

  Drill({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.durationInMinutes,
    required this.position,
    required this.focusArea,
    required List<String> steps,
  }) : steps = List.unmodifiable(steps);

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    difficulty,
    durationInMinutes,
    position,
    focusArea,
    steps,
  ];
}
