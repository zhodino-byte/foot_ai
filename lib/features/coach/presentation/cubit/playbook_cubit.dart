import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foot_ai/core/error/failure.dart';

import '../../domain/entities/drill.dart';
import '../../domain/usecases/get_saved_drills.dart';
import '../../domain/usecases/save_drill.dart';
import '../../domain/usecases/delete_drill.dart';

import 'playbook_state.dart';

class PlaybookCubit extends Cubit<PlaybookState> {
  final GetSavedDrills _getSavedDrills;
  final SaveDrill _saveDrill;
  final DeleteDrill _deleteDrill;

  PlaybookCubit(this._getSavedDrills, this._saveDrill, this._deleteDrill)
    : super(const PlaybookInitial());

  Future<void> loadDrills() {
    return _execute(() async {});
  }

  Future<void> saveDrill(Drill drill) {
    return _execute(() => _saveDrill(drill));
  }

  Future<void> deleteDrill(String id) {
    return _execute(() => _deleteDrill(id));
  }

  Future<void> _execute(Future<void> Function() action) async {
    if (isClosed || state is PlaybookLoading) return;

    emit(const PlaybookLoading());

    try {
      await action();

      final drills = await _getSavedDrills();

      if (isClosed) return;

      emit(PlaybookSuccess(drills));
    } on Failure catch (failure) {
      if (isClosed) return;

      emit(PlaybookError(failure.type));
    } catch (error, stackTrace) {
      if (isClosed) return;

      addError(error, stackTrace);

      emit(const PlaybookError(FailureType.unexpected));
    }
  }
}
