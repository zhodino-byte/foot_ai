import 'package:equatable/equatable.dart';
import 'package:foot_ai/core/error/failure.dart';

import '../../domain/entities/drill.dart';

sealed class PlaybookState extends Equatable {
  const PlaybookState();

  @override
  List<Object?> get props => [];
}

final class PlaybookInitial extends PlaybookState {
  const PlaybookInitial();
}

final class PlaybookLoading extends PlaybookState {
  const PlaybookLoading();
}

final class PlaybookSuccess extends PlaybookState {
  final List<Drill> drills;

  PlaybookSuccess(List<Drill> drills) : drills = List.unmodifiable(drills);

  @override
  List<Object?> get props => [drills];
}

final class PlaybookError extends PlaybookState {
  final FailureType type;

  const PlaybookError(this.type);

  @override
  List<Object?> get props => [type];
}
