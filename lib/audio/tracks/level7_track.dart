import '../note.dart';
import '../track.dart';

// "Crystalline Ascent" – Level 7 in-game theme
// Key: G major (G A B C D E F#) | Tempo: 160 BPM | Waveform: square
// Style: bright, escalating intensity, triumphant yet driving
//
// Durations at 160 BPM:
//   sixteenth   (s)  = 0.094 s
//   eighth      (e)  = 0.188 s
//   dot-quarter (dq) = 0.563 s
const double _s = 0.094;
const double _e = 0.188;
const double _dq = 0.563;

/// Looping level-7 music track – "Crystalline Ascent".
/// Play with [MusicEngine.instance.playTrack].
const Track level7Track = Track(
  waveform: WaveForm.square,
  notes: [
    // ── Phrase A: Crystalline ascending motif (bars 1–2) ─────────────────────────
    // G major arpeggio climbs to D5, bright and optimistic
    Note(freq: Freq.g4, duration: _e, volume: 1.00),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _dq, volume: 0.90, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),

    // ── Phrase A' answer: Leap higher (bars 3–4) ──────────────────────────────────
    // Peak on B5, answers with falling gesture back to stable G4
    Note(freq: Freq.b5, duration: _e, volume: 1.00),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _dq, volume: 0.90, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.b4, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),

    // ── Phrase B: Development – chromatic tension (bars 5–6) ──────────────────────
    // Minor tonality intrudes for contrast: F natural introduces darkness
    Note(freq: Freq.a5, duration: _e, volume: 1.00),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.d5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _e, volume: 0.90),

    // ── Phrase C: Machine-gun rise (bars 7–8) ─────────────────────────────────────
    // Sixteenth-note cascade propels toward climax
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.95),
    Note(freq: Freq.b5, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.75),

    // ── Phrase D: Climactic peak (bars 9–10) ──────────────────────────────────────
    // Double-strike accent on D5 before resolving back to G root
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.b5, duration: _s, volume: 0.95),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.80),
    Note(freq: Freq.b4, duration: _e, volume: 0.75),

    // ── Coda: Resolve cleanly to G major root (bars 11–12) ────────────────────────
    // Stepwise descent resolves back to G4 for loopable seamless playback
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _s, volume: 0.85),
    Note(freq: Freq.g4, duration: _s, volume: 0.80),
    Note(freq: Freq.e4, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),
    Note(freq: Freq.g4, duration: _dq, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
