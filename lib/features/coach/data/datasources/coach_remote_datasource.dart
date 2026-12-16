import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:foot_ai/features/coach/data/models/drill.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/config/api_config.dart';
import '../../../../core/error/exceptions.dart';

import '../../domain/entities/football_position.dart';
import '../../domain/entities/focus_area.dart';

class CoachRemoteDataSource {
  final Dio _dio;

  const CoachRemoteDataSource(this._dio);

  Future<DrillModel> generateDrill({
    required FootballPosition position,
    required FocusArea focusArea,
  }) async {
    if (ApiConfig.apiKey.isEmpty || ApiConfig.modelName.isEmpty) {
      throw const ConfigurationException();
    }

    try {
      final response = await _dio.post<String>(
        ApiConfig.endpoint,
        options: Options(
          responseType: ResponseType.plain,
          headers: {
            'Authorization': 'Bearer ${ApiConfig.apiKey}',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': ApiConfig.modelName,
          'messages': [
            {
              'role': 'system',
              'content': '''
You are an American football skills coach.
Generate one practical and safe training drill.
Use clear instructions and realistic training durations.
Adapt the focus area to the player's position.
Return a JSON object matching the provided schema.
''',
            },
            {
              'role': 'user',
              'content':
                  '''
Position: ${position.name}
Focus area: ${focusArea.name}
Duration: 1 to 60 minutes.
''',
            },
          ],
          'provider': {'require_parameters': true},
          'response_format': _responseFormat,
        },
      );

      final body = jsonDecode(response.data ?? '');

      if (body case {
        'choices': [{'message': {'content': final String content}}, ...],
      }) {
        final generated = jsonDecode(content);

        if (generated is Map<String, dynamic>) {
          return DrillModel.fromJson({
            ...generated,
            'id': const Uuid().v4(),
            'position': position.name,
            'focusArea': focusArea.name,
          });
        }
      }

      throw const FormatException('Invalid API response');
    } on FormatException {
      throw const InvalidResponseException();
    }
  }

  static const _responseFormat = {
    'type': 'json_schema',
    'json_schema': {
      'name': 'football_drill',
      'strict': true,
      'schema': {
        'type': 'object',
        'properties': {
          'title': {'type': 'string'},
          'description': {'type': 'string'},
          'durationMinutes': {'type': 'integer'},
          'difficulty': {
            'type': 'string',
            'enum': ['beginner', 'intermediate', 'advanced'],
          },
          'steps': {
            'type': 'array',
            'items': {'type': 'string'},
          },
        },
        'required': [
          'title',
          'description',
          'durationMinutes',
          'difficulty',
          'steps',
        ],
        'additionalProperties': false,
      },
    },
  };
}
