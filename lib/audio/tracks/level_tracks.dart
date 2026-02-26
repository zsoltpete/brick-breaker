import '../track.dart';
import 'level1_track.dart';
import 'level2_track.dart';
import 'level3_track.dart';
import 'level4_track.dart';
import 'level5_track.dart';
import 'level6_track.dart';
import 'level7_track.dart';
import 'level8_track.dart';
import 'level9_track.dart';
import 'level10_track.dart';

/// Returns the [Track] associated with the given level [id].
///
/// Used by [GamePage] on first load and by [LevelCompleteOverlay] when the
/// player continues to the next level without leaving [GamePage].
Track trackForLevel(int id) {
  switch (id) {
    case 10:
      return level10Track;
    case 9:
      return level9Track;
    case 8:
      return level8Track;
    case 7:
      return level7Track;
    case 6:
      return level6Track;
    case 5:
      return level5Track;
    case 4:
      return level4Track;
    case 3:
      return level3Track;
    case 2:
      return level2Track;
    case 1:
    default:
      return level1Track;
  }
}
