import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class GenerateDrills {
  final CoachRepository repository;

  GenerateDrills({required this.repository});

  Future<List<Drill>> call(FootballPosition position, FocusArea focusArea) {
    return repository.generateDrills(position: position, focusArea: focusArea);
  }
}
