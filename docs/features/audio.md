# Audio

## Architecture
All audio is procedural — no MP3/OGG files. Two singletons:

| Singleton | Responsibility |
|-----------|---------------|
| `MusicEngine.instance` | Background chiptune via persistent SoLoud oscillator |
| `SfxEngine.instance` | One-shot SFX bursts |

Both are initialised in `main()` before `runApp()`. Enabled/disabled via `SettingsBloc.isSoundEnabled` → `setEnabled(bool)` on both engines.

## MusicEngine
- One persistent oscillator; pitch is changed per note via `SoLoud.setWaveformFreq()`
- No start/stop between notes → eliminates click artifacts
- Waveform changes between tracks by disposing and recreating the audio source
- Tempo driven by a Dart `Timer` scheduled per beat duration
- Seamless loop: when note index reaches end, resets to 0

## SfxEngine
Generates short waveform bursts for:
| Event | Sound |
|-------|-------|
| Brick destroyed | Square-wave burst |
| Ball lost | Glissando (descending pitch sweep) |
| Level complete | Ascending arpeggio |
| Game over | Descending arpeggio |

## Track data structure
```dart
// lib/audio/track.dart
class Track {
  final List<Note> notes;
  final int bpm;
  final WaveForm waveForm;
}

class Note {
  final double frequency; // Hz, use Freq constants
  final int durationBeats;
}
```

## Existing tracks
| File | Track name | BPM | Waveform | Used on |
|------|-----------|-----|----------|---------|
| `menu_track.dart` | "Starlight Bounce" | 140 | square | Menu page |
| `level1_track.dart` | — | — | — | Level 1 |
| `level2_track.dart` | — | — | — | Level 2 |
| `level3_track.dart` | — | — | — | Level 3 |
| `level4_track.dart` | — | — | — | Level 4 |
| `level5_track.dart` | "Candy Bounce" | 130 | square | Level 5 |
| `level6_track.dart` | "Molten Core" | 145 | saw | Level 6 |
| `level7_track.dart` | "Crystalline Ascent" | 160 | square | Level 7 |
| `level8_track.dart` | "Urgent Ascent" | 140 | triangle | Level 8 |
| `level9_track.dart` | "Inferno Peak" | 170 | saw | Level 9 |
| `level10_track.dart` | "Apex Conquest" | 175 | square | Level 10 |

Track is selected in `GamePage._trackForLevel(int id)`.

## Adding a new track
Follow `.claude/skills/chiptune-music/SKILL.md` for waveform/BPM rules and note construction.
Register the new track in `_trackForLevel()` using the level id.

## Waveform selection guidelines (from chiptune-music skill)
- `square` – punchy, classic chiptune; default for early levels
- `triangle` – softer, melodic; good for atmospheric mid-levels
- `sawtooth` – aggressive, bright; hard levels
- `sine` – smooth; menu / calm moments
