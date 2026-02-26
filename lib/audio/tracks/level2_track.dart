import '../note.dart';
import '../track.dart';

// "Confident Stride" – Level 2 in-game theme
// Key: D major pentatonic (D E G A B)
// Tempo: 125 BPM
//   sixteenth  (s)  = 0.120 s
//   eighth     (e)  = 0.240 s
//   dot-quarter(dq) = 0.720 s
// Waveform: triangle – warmer, fuller tone
// Mood: confident, marching, driving – not aggressive
// Loop: ~12 s, last note resolves to rest so loop is seamless

const double _s = 0.120;
const double _e = 0.240;
const double _dq = 0.720;

/// Looping level-2 music track. Play with [MusicEngine.instance.playTrack].
const Track level2Track = Track(
  waveform: WaveForm.triangle,
  notes: [
    // ── Phrase A ──────────────────────────────────────────────────────────────
    // D5(e,1.0) → E5(s,0.80) → G5(s,0.90) → A5(dq,1.0,att=20) → rest(s)
    // → A5(s,0.80) → G5(e,0.85) → E5(e,0.80)
    Note(freq: Freq.d5, duration: _e, volume: 1.0),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _dq, volume: 1.0, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),

    // ── Phrase A' ─────────────────────────────────────────────────────────────
    // D5(e,0.90) → B4(s,0.80) → A4(s,0.85) → G4(dq,0.85,att=15) → rest(s)
    // → A4(s,0.80) → B4(e,0.85) → D5(e,0.90)
    Note(freq: Freq.d5, duration: _e, volume: 0.90),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _s, volume: 0.85),
    Note(freq: Freq.g4, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _e, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.90),

    // ── Phrase B ──────────────────────────────────────────────────────────────
    // E5(e,0.90) → G5(s,0.90) → A5(s,0.95) → B5(dq,1.0,att=25) → rest(s)
    // → A5(s,0.85) → G5(e,0.85) → E5(e,0.80)
    Note(freq: Freq.e5, duration: _e, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.95),
    Note(freq: Freq.b5, duration: _dq, volume: 1.0, attackMs: 25),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),

    // ── Phrase C ──────────────────────────────────────────────────────────────
    // G5(e,0.90) → A5(s,0.85) → G5(s,0.80) → E5(dq,0.85,att=15) → D5(s,0.80)
    // → E5(s,0.80) → G5(e,0.85) → A5(e,0.90)
    Note(freq: Freq.g5, duration: _e, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.a5, duration: _e, volume: 0.90),

    // ── Phrase D (build-up) ───────────────────────────────────────────────────
    // D5(s,0.80) → E5(s,0.85) → G5(s,0.90) → A5(s,0.95)
    // → B5(dq,1.0,att=20) → A5(s,0.85) → G5(s,0.80) → E5(e,0.80) → D5(e,0.75)
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.95),
    Note(freq: Freq.b5, duration: _dq, volume: 1.0, attackMs: 20),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.75),

    // ── Kóda (loop close) ─────────────────────────────────────────────────────
    // B4(e,0.85) → A4(s,0.80) → G4(s,0.75) → A4(e,0.85) → B4(s,0.80)
    // → D5(s,0.80) → D5(dq,1.0,att=30) → rest(s)
    Note(freq: Freq.b4, duration: _e, volume: 0.85),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.g4, duration: _s, volume: 0.75),
    Note(freq: Freq.a4, duration: _e, volume: 0.85),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _dq, volume: 1.0, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
