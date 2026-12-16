import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class DeleteDrill {
  final CoachRepository repository;

  DeleteDrill({required this.repository});

  Future<void> call(String drillId) {
    return repository.deleteDrill(drillId);
  }
}
