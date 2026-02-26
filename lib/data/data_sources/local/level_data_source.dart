import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../core/constants/game_constants.dart';
import '../../models/level_model.dart';

class LevelDataSource {
  Future<LevelModel> loadLevel(int levelId) async {
    final path =
        '${GameConstants.levelsDir}level_${levelId.toString().padLeft(2, '0')}.json';
    final jsonString = await rootBundle.loadString(path);
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return LevelModel.fromJson(json);
  }
}
