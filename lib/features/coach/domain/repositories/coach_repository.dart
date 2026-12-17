import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';

abstract interface class CoachRepository {
  Future<Drill> generateDrill({
    required FootballPosition position,
    required FocusArea focusArea,
  });

  Future<List<Drill>> getSavedDrills();

  Future<void> saveDrill(Drill drill);

  Future<void> deleteDrill(String drillId);
}
