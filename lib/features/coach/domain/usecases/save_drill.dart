import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class SaveDrill {
  final CoachRepository repository;

  SaveDrill({required this.repository});

  Future<void> call(Drill drill) {
    return repository.saveDrill(drill);
  }
}
