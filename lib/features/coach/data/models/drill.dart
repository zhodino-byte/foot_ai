import 'package:foot_ai/features/coach/domain/entities/drill.dart';
import 'package:foot_ai/features/coach/domain/entities/focus_area.dart';
import 'package:foot_ai/features/coach/domain/entities/football_position.dart';

class DrillModel {
  final Drill _drill;

  const DrillModel.fromEntity(Drill drill) : _drill = drill;

  Drill toEntity() => _drill;

  factory DrillModel.fromJson(Map<String, dynamic> json) {
    final duration = json['durationMinutes'];
    final steps = json['steps'];

    if (duration == null || steps == null) {
      throw FormatException('Invalid drill JSON');
    }

    if (duration is! int || duration <= 0) {
      throw FormatException('Invalid duration in drill JSON');
    }

    if (steps is! List ||
        steps.isEmpty ||
        steps.any((step) => step is! String)) {
      throw FormatException('Invalid steps in drill JSON');
    }

    return DrillModel.fromEntity(
      Drill(
        id: _readString(json, 'id'),
        position: _readEnum(FootballPosition.values, json['position']),
        focusArea: _readEnum(FocusArea.values, json['focusArea']),
        title: _readString(json, 'title'),
        description: _readString(json, 'description'),
        difficulty: _readEnum(DrillDifficulty.values, json['difficulty']),
        steps: List<String>.from(steps),
        durationInMinutes: duration,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': _drill.id,
    'position': _drill.position.name,
    'focusArea': _drill.focusArea.name,
    'title': _drill.title,
    'description': _drill.description,
    'difficulty': _drill.difficulty.name,
    'steps': _drill.steps,
    'durationMinutes': _drill.durationInMinutes,
  };

  static String _readString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null || value is! String) {
      throw FormatException('Invalid string value for key: $key');
    }
    return value.trim();
  }

  static T _readEnum<T extends Enum>(List<T> values, dynamic value) {
    for (final value in values) {
      if (value.name == value) {
        return value;
      }
    }

    throw const FormatException("Invalide enum value");
  }
}
