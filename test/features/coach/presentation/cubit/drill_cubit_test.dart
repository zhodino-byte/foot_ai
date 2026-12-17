import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/domain/usecases/generate_drills.dart';
import 'package:foot_ai/features/coach/presentation/cubit/drill_cubit.dart';
import 'package:foot_ai/features/coach/presentation/cubit/drill_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class MockCoachRepository extends Mock implements CoachRepository {}

void main() {
  late MockCoachRepository repository;
  late GenerateDrills generateDrill;

  final testDrill = Drill(
    id: 'test-id',
    position: FootballPosition.cb,
    focusArea: FocusArea.footwork,
    title: 'Backpedal Drill',
    description: 'Improve defensive footwork.',
    durationInMinutes: 15,
    difficulty: DrillDifficulty.easy,
    steps: [
      'Start in an athletic stance.',
      'Backpedal five yards.',
      'Plant and drive forward.',
    ],
  );

  setUp(() {
    repository = MockCoachRepository();
    generateDrill = GenerateDrills(repository: repository);
  });

  blocTest<DrillCubit, DrillState>(
    'emits Loading and Success when generation succeeds',

    build: () {
      when(
        () => repository.generateDrill(
          position: FootballPosition.cb,
          focusArea: FocusArea.footwork,
        ),
      ).thenAnswer((_) async => testDrill);

      return DrillCubit(generateDrill);
    },

    act: (cubit) => cubit.generateDrill(
      position: FootballPosition.cb,
      focus: FocusArea.footwork,
    ),

    expect: () => [const DrillLoading(), DrillSuccess(testDrill)],

    verify: (_) {
      verify(
        () => repository.generateDrill(
          position: FootballPosition.cb,
          focusArea: FocusArea.footwork,
        ),
      ).called(1);
    },
  );

  blocTest<DrillCubit, DrillState>(
    'emits Loading and Error when generation fails',

    build: () {
      when(
        () => repository.generateDrill(
          position: FootballPosition.cb,
          focusArea: FocusArea.footwork,
        ),
      ).thenAnswer((_) async => throw const Failure(FailureType.network));

      return DrillCubit(generateDrill);
    },

    act: (cubit) => cubit.generateDrill(
      position: FootballPosition.cb,
      focus: FocusArea.footwork,
    ),

    expect: () => [const DrillLoading(), const DrillError(FailureType.network)],
  );

  blocTest<DrillCubit, DrillState>(
    'retries the last request after a failure',

    build: () {
      var attempts = 0;

      when(
        () => repository.generateDrill(
          position: FootballPosition.cb,
          focusArea: FocusArea.footwork,
        ),
      ).thenAnswer((_) async {
        attempts++;

        if (attempts == 1) {
          throw const Failure(FailureType.network);
        }

        return testDrill;
      });

      return DrillCubit(generateDrill);
    },

    act: (cubit) async {
      await cubit.generateDrill(
        position: FootballPosition.cb,
        focus: FocusArea.footwork,
      );

      await cubit.retry();
    },

    expect: () => [
      const DrillLoading(),
      const DrillError(FailureType.network),
      const DrillLoading(),
      DrillSuccess(testDrill),
    ],

    verify: (_) {
      verify(
        () => repository.generateDrill(
          position: FootballPosition.cb,
          focusArea: FocusArea.footwork,
        ),
      ).called(2);
    },
  );
}
