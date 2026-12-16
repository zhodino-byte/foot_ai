import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class GetSavedDrills {
  final CoachRepository repository;

  GetSavedDrills({required this.repository});

  Future<List<Drill>> call() {
    return repository.getSavedDrills();
  }
}
