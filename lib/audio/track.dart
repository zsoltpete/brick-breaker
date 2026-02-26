import 'package:flutter_soloud/flutter_soloud.dart';

// Re-export WaveForm so track files only need to import this file.
export 'package:flutter_soloud/flutter_soloud.dart' show WaveForm;

import 'note.dart';

/// A complete music track: sequenced notes + oscillator waveform.
///
/// [waveform] determines the timbre of the synthesizer for this track.
/// Changing waveform between tracks gives each level a distinct character:
/// - [WaveForm.square]   → classic chiptune (bright, buzzy)
/// - [WaveForm.triangle] → warmer, rounder tone
/// - [WaveForm.saw]      → harsh, aggressive (higher levels)
class Track {
  const Track({required this.notes, this.waveform = WaveForm.square});

  final List<Note> notes;
  final WaveForm waveform;
}
