import '../note.dart';
import '../track.dart';

// "Candy Bounce" – Level 5 in-game theme
// Key: F major (F G A Bb C D E) | Tempo: 130 BPM | Waveform: square
// Mood: light, playful, upbeat, encouraging – suits a fun easy level with lots of power-ups
//
// Durations at 130 BPM:
//   sixteenth (s)  = 0.115 s
//   eighth    (e)  = 0.231 s
//   quarter   (q)  = 0.462 s
//   dot-eighth(de) = 0.346 s
//
// Structure: A – B – A' – C – D – Coda  (12 bars, ~10.5 s loop)
// Loopable: last note resolves to root F5 so the loop restarts seamlessly.
// Character: skippy, bouncy arpeggios and playful repeated-note figures with
// bright volume accents – distinct from all existing tracks.

const double _s = 0.115; // sixteenth
const double _e = 0.231; // eighth
const double _q = 0.462; // quarter
const double _de = 0.346; // dotted eighth

/// Looping level-5 music track – "Candy Bounce".
/// Play with [MusicEngine.instance.playTrack].
const Track level5Track = Track(
  waveform: WaveForm.square,
  notes: [
    // ── Phrase A: bouncy skip up the F-major triad, hop on C5 (bars 1–2) ───────
    // F5(e,1.0) → A5(s,0.85) → C5 stutter × 2 → F5(q,0.90) → rest → A5(e,0.80)
    Note(freq: Freq.f5, duration: _e, volume: 1.00),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.75),
    Note(freq: Freq.f5, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),

    // ── Phrase B: playful neighbour-note dance around A5 (bars 3–4) ─────────────
    // G5(e,0.85) → A5(s,1.0) → G5(s,0.80) → F5(de,0.85) → A5(s,0.80)
    // → C5(s,0.75) → F5(e,0.90) → F5(e,0.80)
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 1.00),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _de, volume: 0.85, attackMs: 15),
    Note(freq: Freq.a5, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.75),
    Note(freq: Freq.f5, duration: _e, volume: 0.90),
    Note(freq: Freq.f5, duration: _e, volume: 0.80),

    // ── Phrase A': variant – starts low at C5, leaps up to F5 peak (bars 5–6) ──
    // C5(e,0.80) → F5(s,0.90) → A5(s,0.95) → F5(de,1.00,att=20) → rest
    // → C5(s,0.75) → D5(e,0.80) → F5(e,0.85)
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.95),
    Note(freq: Freq.f5, duration: _de, volume: 1.00, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.c5, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.f5, duration: _e, volume: 0.85),

    // ── Phrase C: sunny D-chord detour, adds brightness before return (bars 7–8)
    // D5(e,0.90) → F5(s,0.85) → A5(s,0.90) → D5(de,0.85,att=15) → C5(s,0.80)
    // → D5(s,0.80) → F5(e,0.85) → A5(e,0.90)
    Note(freq: Freq.d5, duration: _e, volume: 0.90),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.d5, duration: _de, volume: 0.85, attackMs: 15),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _e, volume: 0.85),
    Note(freq: Freq.a5, duration: _e, volume: 0.90),

    // ── Phrase D: sixteenth-note staircase run, lands on high A5 (bars 9–10) ───
    // C5(s) → D5(s) → F5(s) → G5(s) → A5(de,1.0,att=25)
    // → G5(s) → F5(s) → D5(e) → C5(e)
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.a5, duration: _de, volume: 1.00, attackMs: 25),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.75),

    // ── Coda: cheerful stepwise descent resolves back to F5 root (bars 11–12) ──
    // A5(s) → G5(s) → F5(s) → E5(s) → D5(e) → C5(e)
    // → F5(q,1.00,att=30) → rest(s)
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.75),
    Note(freq: Freq.f5, duration: _q, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
