import 'package:equatable/equatable.dart';
import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/domain/entities/drill.dart';

sealed class DrillState extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class DrillInitial extends DrillState {
  const new();
}

final class DrillLoading extends DrillState {
  const new();
}

final class DrillError extends DrillState {
  final FailureType failureType;

  const new(this.failureType);

  @override
  List<Object?> get props => [failureType];
}

final class DrillSuccess extends DrillState {
  final Drill drill;

  const new(this.drill);

  @override
  List<Object?> get props => [drill];
}
