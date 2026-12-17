import 'package:dio/dio.dart';
import 'package:foot_ai/features/coach/data/datasources/coach_local_data_source.dart';
import 'package:foot_ai/features/coach/data/datasources/coach_remote_datasource.dart';
import 'package:foot_ai/features/coach/data/repositories/coach_repository.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';
import 'package:foot_ai/features/coach/domain/usecases/delete_drill.dart';
import 'package:foot_ai/features/coach/domain/usecases/generate_drills.dart';
import 'package:foot_ai/features/coach/domain/usecases/get_saved_drills.dart';
import 'package:foot_ai/features/coach/domain/usecases/save_drill.dart';
import 'package:foot_ai/features/coach/presentation/cubit/drill_cubit.dart';
import 'package:foot_ai/features/coach/presentation/cubit/playbook_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 60),
      ),
    ),
    dispose: (dio) => dio.close(force: true),
  );

  getIt.registerLazySingleton<SharedPreferencesAsync>(
    () => SharedPreferencesAsync(),
  );

  getIt.registerLazySingleton<CoachRemoteDataSource>(
    () => CoachRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerLazySingleton<CoachLocalDataSource>(
    () => CoachLocalDataSource(getIt<SharedPreferencesAsync>()),
  );

  getIt.registerLazySingleton<CoachRepository>(
    () => CoachRepositoryImpl(
      remoteDataSource: getIt<CoachRemoteDataSource>(),
      localDataSource: getIt<CoachLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<GenerateDrills>(
    () => GenerateDrills(repository: getIt<CoachRepository>()),
  );

  getIt.registerLazySingleton<GetSavedDrills>(
    () => GetSavedDrills(repository: getIt<CoachRepository>()),
  );

  getIt.registerLazySingleton<SaveDrill>(
    () => SaveDrill(repository: getIt<CoachRepository>()),
  );

  getIt.registerLazySingleton<DeleteDrill>(
    () => DeleteDrill(repository: getIt<CoachRepository>()),
  );

  getIt.registerFactory<DrillCubit>(() => DrillCubit(getIt<GenerateDrills>()));

  getIt.registerFactory<PlaybookCubit>(
    () => PlaybookCubit(
      getIt<GetSavedDrills>(),
      getIt<SaveDrill>(),
      getIt<DeleteDrill>(),
    ),
  );
}
