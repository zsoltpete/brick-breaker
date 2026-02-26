import '../note.dart';
import '../track.dart';

// "Chaos Engine" – Level 4 in-game theme
// Key: C minor (C D E F G A B) | Tempo: 150 BPM | Waveform: saw
// Style: relentless, chaotic, maximum intensity
//
// Durations at 150 BPM:
//   sixteenth   (s)  = 0.100 s
//   eighth      (e)  = 0.200 s
//   quarter     (q)  = 0.400 s
//   dot-quarter (dq) = 0.600 s
const double _s = 0.100;
const double _e = 0.200;
const double _dq = 0.600;

/// Looping level-4 music track – "Chaos Engine".
/// Play with [MusicEngine.instance.playTrack].
const Track level4Track = Track(
  waveform: WaveForm.saw,
  notes: [
    // ── Phrase A ──────────────────────────────────────────────────────────────
    Note(freq: Freq.g5, duration: _e, volume: 1.00),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _e, volume: 0.90),

    // ── Phrase A' ─────────────────────────────────────────────────────────────
    Note(freq: Freq.a5, duration: _e, volume: 1.00),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _e, volume: 0.90),

    // ── Phrase B – peak ───────────────────────────────────────────────────────
    Note(freq: Freq.c6, duration: _e, volume: 1.00),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),

    // ── Phrase C – tritone tension ────────────────────────────────────────────
    Note(freq: Freq.g4, duration: _e, volume: 0.85),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _dq, volume: 0.90, attackMs: 15),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _e, volume: 0.85),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),

    // ── Phrase D – machine-gun build-up ───────────────────────────────────────
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.a5, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.75),

    // ── Coda – resolves to C minor root, loops cleanly ────────────────────────
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),
    Note(freq: Freq.c5, duration: _dq, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
