---
name: chiptune-music
description: Use when creating game music, sound effects, chiptune, 8-bit audio, background music, or any sound synthesis for the Brick Breaker game. Triggers on: music, sound, audio, chiptune, 8-bit, melody, sfx.
user-invokable: true
---

# Chiptune Music – Brick Breaker

## Tech stack
- `flutter_soloud` package (szintetizátor + lejátszó)
- Hangok: square wave, triangle wave, saw wave (eredeti 8-bit NES/GB-stílus)
- Nem MP3 fájlok – procedurális hangszintézis valós időben

## Fájlstruktúra
```
lib/audio/
├── note.dart              → Note adatosztály + Freq frekvencia-konstansok
├── track.dart             → Track osztály + WaveForm re-export
├── music_engine.dart      → MusicEngine singleton (szintetizátor + szekvenszer)
├── sfx_engine.dart        → SfxEngine singleton (effektek)
└── tracks/
    ├── menu_track.dart    → menuTrack: const Track
    ├── level1_track.dart  → level1Track: const Track
    ├── level2_track.dart  → level2Track: const Track
    ├── level3_track.dart  → level3Track: const Track
    └── level4_track.dart  → level4Track: const Track
    (… further levels follow the same naming pattern)
```

## Dallam reprezentáció
Zenét NE hardcode-olj – `Track` adatstruktúrát használj:

```dart
// lib/audio/tracks/my_track.dart
import '../note.dart';
import '../track.dart'; // also re-exports WaveForm

const double _s = 0.125; // sixteenth note @120BPM
const double _e = 0.250; // eighth note
const double _q = 0.500; // quarter note

const Track myTrack = Track(
  waveform: WaveForm.square,   // square | triangle | saw
  notes: [
    Note(freq: Freq.c5, duration: _e, volume: 1.00),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
  ],
);
```

## SoLoud API referencia
```dart
// Init (main.dart-ban, runApp() előtt)
await MusicEngine.instance.init();
await SfxEngine.instance.init();

// Track lejátszás
MusicEngine.instance.playTrack(myTrack);

// Leállítás / mute
MusicEngine.instance.setEnabled(false);
SfxEngine.instance.setEnabled(false);
```

## Hangeffekt receptek
| Effekt | Hullám | Frekvencia | Időtartam |
|--------|--------|------------|-----------|
| Brick hit | square burst | 880 Hz | 80 ms |
| Ball lost | square glissando | 400→100 Hz | 500 ms |
| Level clear | square arpeggio | C5-E5-G5-C6 | 4×150 ms |
| Game over | square arpeggio ↓ | G4-E4-C4-G3 | 4×300 ms |

## Singleton szabályok
- `MusicEngine.instance` – ne példányosítsd, ne hívj `init()`-et kétszer
- `SfxEngine.instance` – a `MusicEngine.init()` UTÁN hívd `SfxEngine.init()`-et
- `dispose()` csak app-exit esetén (nem game over, nem pause)
- Volume: `music = 0.6`, `sfx = 0.9`

## Integráció – amit mindig meg kell csinálni

### main.dart
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MusicEngine.instance.init();
  await SfxEngine.instance.init();
  runApp(const BrickBreakerApp());
}
```

### Settings toggle
`SettingsBloc.isSoundEnabled` → `MusicEngine.instance.setEnabled(bool)`
                               + `SfxEngine.instance.setEnabled(bool)`

### Navigáció
| Esemény | Hívás |
|---------|-------|
| MenuPage megjelenés | `MusicEngine.instance.playTrack(menuTrack)` |
| GamePage `initState` | `MusicEngine.instance.playTrack(_trackForLevel(levelId))` |
| GamePage `dispose` | `MusicEngine.instance.playTrack(menuTrack)` |

A `_trackForLevel(int id)` helper a game page-ben van definiálva – minden új level track-et ide kell bekötni.

## Frekvencia konstansok (Freq osztály – note.dart)
```
G3=196.00  A3=220.00  B3=246.94
C4=261.63  D4=293.66  E4=329.63  F4=349.23  G4=392.00  A4=440.00  B4=493.88
C5=523.25  D5=587.33  E5=659.25  F5=698.46  G5=783.99  A5=880.00  B5=987.77
C6=1046.50
rest=0 (szünet)
```

## Kalibrálás
Ha a dallam nem a várt magasságban szól, állítsd a `_baseFreq` konstanst
a `MusicEngine` és `SfxEngine` osztályokban (alapértelmezett: `220.0` Hz = A3).
