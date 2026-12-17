import 'dart:convert';

import 'package:foot_ai/features/coach/data/models/drill.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CoachLocalDataSource {
  final SharedPreferencesAsync _sharedPreferences;

  const CoachLocalDataSource(this._sharedPreferences);

  static const String _keyPrefix = "saved_drill_v1_";

  String _key(String id) => "$_keyPrefix$id";

  Future<List<DrillModel>> getSavedDrills() async {
    final entries = await _sharedPreferences.getAll();

    final drills = <DrillModel>[];

    for (final entry in entries.entries) {
      if (!entry.key.startsWith(_keyPrefix)) {
        continue;
      }

      final value = entry.value;

      if (value is! String) {
        throw const FormatException("Invalid saved drill");
      }

      final json = jsonDecode(value);

      if (json is! Map<String, dynamic>) {
        throw const FormatException("Invalid json parsing");
      }

      final model = DrillModel.fromJson(json);

      if (entry.key != _key(model.toEntity().id)) {
        throw const FormatException("Invalid drill ID");
      }

      drills.add(model);
    }

    drills.sort((a, b) => a.toEntity().title.compareTo(b.toEntity().title));

    return drills;
  }

  Future<void> saveDrill(DrillModel drill) async {
    final String id = drill.toEntity().id;

    final json = jsonEncode(drill.toJson());

    await _sharedPreferences.setString(_key(id), json);
  }

  Future<void> deleteDrill(String id) async {
    await _sharedPreferences.remove(_key(id));
  }
}
