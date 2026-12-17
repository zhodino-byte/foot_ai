import 'package:dio/dio.dart';
import 'package:foot_ai/core/error/exceptions.dart';
import 'package:foot_ai/core/error/failure.dart';
import 'package:foot_ai/features/coach/data/datasources/coach_local_data_source.dart';
import 'package:foot_ai/features/coach/data/datasources/coach_remote_datasource.dart';
import 'package:foot_ai/features/coach/data/models/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';
import 'package:foot_ai/features/coach/domain/repositories/coach_repository.dart';

class CoachRepositoryImpl implements CoachRepository {
  final CoachRemoteDataSource _remoteDataSource;
  final CoachLocalDataSource _localDataSource;

  new({required this._remoteDataSource, required this._localDataSource});

  @override
  Future<void> deleteDrill(String drillId) {
    return _localDataSource.deleteDrill(drillId);
  }

  @override
  Future<Drill> generateDrill({
    required FootballPosition position,
    required FocusArea focusArea,
  }) async {
    try {
      final drillModel = await _remoteDataSource.generateDrill(
        position: position,
        focusArea: focusArea,
      );

      return drillModel.toEntity();
    } on DioException catch (e, stackTrace) {
      Error.throwWithStackTrace(_mapDioException(e), stackTrace);
    } on InvalidResponseException {
      throw const Failure(FailureType.invalidResponse);
    } on ConfigurationException {
      throw const Failure(FailureType.configuration);
    } on Exception {
      throw const Failure(FailureType.unexpected);
    }
  }

  Failure _mapDioException(DioException exception) {
    return switch (exception.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout => const Failure(FailureType.timeout),

      DioExceptionType.connectionError => const Failure(FailureType.network),

      DioExceptionType.badResponse => _mapStatusCode(
        exception.response?.statusCode,
      ),

      DioExceptionType.badCertificate => const Failure(
        FailureType.requestRejected,
      ),

      DioExceptionType.cancel ||
      DioExceptionType.unknown => const Failure(FailureType.unexpected),
    };
  }

  Failure _mapStatusCode(int? statusCode) {
    return switch (statusCode ?? 0) {
      401 || 403 => const Failure(FailureType.unauthorized),

      408 => const Failure(FailureType.timeout),

      429 => const Failure(FailureType.rateLimited),

      >= 500 && <= 599 => const Failure(FailureType.server),

      _ => const Failure(FailureType.requestRejected),
    };
  }

  @override
  Future<List<Drill>> getSavedDrills() {
    return _withStorageHandling<List<Drill>>(() async {
      final models = await _localDataSource.getSavedDrills();

      return List<Drill>.unmodifiable(models.map((elem) => elem.toEntity()));
    });
  }

  Future<T> _withStorageHandling<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Exception catch (_, stackTrace) {
      Error.throwWithStackTrace(const Failure(FailureType.storage), stackTrace);
    }
  }

  @override
  Future<void> saveDrill(Drill drill) {
    return _withStorageHandling(
      () => _localDataSource.saveDrill(DrillModel.fromEntity(drill)),
    );
  }
}
