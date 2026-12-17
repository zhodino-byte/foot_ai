import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';
import 'package:foot_ai/features/coach/domain/usecases/generate_drills.dart';
import 'package:foot_ai/features/coach/presentation/cubit/drill_state.dart';

class DrillCubit extends Cubit<DrillState> {
  final GenerateDrills _generateDrills;

  FootballPosition? _lastPosition;
  FocusArea? _lastFocusArea;

  new(this._generateDrills) : super(const DrillInitial());

  Future<void> generateDrill({
    required FootballPosition position,
    required FocusArea focus,
  }) async {
    if (isClosed || state is DrillLoading) return;

    _lastPosition = position;
    _lastFocusArea = focus;

    emit(const DrillLoading());

    try {
      final drill = await _generateDrills(position, focus);

      if (isClosed) return;

      emit(DrillSuccess(drill));
    } on Failure catch (failure) {
      if (isClosed) return;

      emit(DrillError(failure.type));
    } catch (error, stackTrace) {
      if (isClosed) return;

      addError(error, stackTrace);

      emit(const DrillError(FailureType.unexpected));
    }
  }

  Future<void> retry() async {
    final position = _lastPosition;
    final focusArea = _lastFocusArea;

    if (state is! DrillError || position == null || focusArea == null) {
      return;
    }

    await generateDrill(position: position, focus: focusArea);
  }
}
