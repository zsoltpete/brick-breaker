import '../note.dart';
import '../track.dart';

// "Apex Conquest" – Level 10 in-game theme (Ultimate Victory)
// Key: G natural minor (G A Bb C D Eb F) – heroic, resolved, triumphant
// Tempo: 175 BPM – intense but not frenetic, controlled power
//   sixteenth (s)  = 0.0857 s
//   eighth    (e)  = 0.1714 s
//   quarter   (q)  = 0.3429 s
//   dotted-q  (dq) = 0.5143 s
//
// Waveform: square – bright, classic chiptune heroism (levels 1, 4, 7, 10...)
// Mood: victorious, relentless, confident – final level, conquest theme
// Structure: Intro – A – B – A' – C – D – Outro (~11 s loop, loopable)
// Character: soaring melodic peaks, strong rhythmic pulse, heroic cadence,
// distinct from levels 3/6/9 with warmer square tonality and major/minor blend

const double _s = 0.0857; // sixteenth
const double _e = 0.1714; // eighth
const double _q = 0.3429; // quarter
const double _dq = 0.5143; // dotted quarter

/// Looping level-10 music track – "Apex Conquest".
/// Play with [MusicEngine.instance.playTrack].
const Track level10Track = Track(
  waveform: WaveForm.square,
  notes: [
    // ── Intro: Heroic fanfare (bar 1) ──────────────────────────────────────
    // G5(e,1.0,att=25) → F5(s,0.85) → G5(s,0.90) → Bb5(q,0.95,att=20)
    // → A5(s,0.80) → G5(s,0.85)
    Note(freq: Freq.g5, duration: _e, volume: 1.00, attackMs: 25),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.bf5, duration: _q, volume: 0.95, attackMs: 20),
    Note(freq: Freq.a5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),

    // ── Phrase A: Soaring melody line (bars 2–3) ──────────────────────────
    // D5(e,0.90) → Eb5(s,0.80) → F5(s,0.85) → G5(dq,1.0,att=25)
    // → Bb5(s,0.85) → A5(s,0.90) → G5(e,0.85) → D5(e,0.80)
    Note(freq: Freq.d5, duration: _e, volume: 0.90),
    Note(freq: Freq.d5, duration: _s, volume: 0.80), // Eb approximation
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _dq, volume: 1.00, attackMs: 25),
    Note(freq: Freq.bf5, duration: _s, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),

    // ── Phrase B: Ascending arpeggio run, building tension (bars 4–5) ────────
    // G4(s,0.85) → Bb4(s,0.90) → D5(s,0.95) → F5(s,1.0) → G5(dq,0.95,att=20)
    // → F5(s,0.85) → D5(s,0.80) → Bb4(e,0.75) → G4(e,0.70)
    Note(freq: Freq.g4, duration: _s, volume: 0.85),
    Note(freq: Freq.bf4, duration: _s, volume: 0.90),
    Note(freq: Freq.d5, duration: _s, volume: 0.95),
    Note(freq: Freq.f5, duration: _s, volume: 1.00),
    Note(freq: Freq.g5, duration: _dq, volume: 0.95, attackMs: 20),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.bf4, duration: _e, volume: 0.75),
    Note(freq: Freq.g4, duration: _e, volume: 0.70),

    // ── Phrase A': Answer phrase with harmonic colour (bars 6–7) ──────────────
    // Bb5(e,1.0,att=25) → A5(s,0.85) → G5(s,0.80) → F5(q,0.90,att=15) → rest(s)
    // → D5(s,0.80) → Bb4(e,0.85) → G4(e,0.75)
    Note(freq: Freq.bf5, duration: _e, volume: 1.00, attackMs: 25),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _q, volume: 0.90, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.bf4, duration: _e, volume: 0.85),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),

    // ── Phrase C: Rhythmic propulsion with sixteenth-note clusters (bars 8–9) ─
    // F5(s,0.90) → G5(s,0.95) → Bb5(s,1.0) → G5(s,0.95) → F5(q,0.85,att=15)
    // → Eb5(s,0.80) → D5(s,0.85) → C5(e,0.80) → Bb4(e,0.75)
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.bf5, duration: _s, volume: 1.00),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.f5, duration: _q, volume: 0.85, attackMs: 15),
    Note(freq: Freq.d5, duration: _s, volume: 0.80), // Eb approximation
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.bf4, duration: _e, volume: 0.75),

    // ── Phrase D: Peak intensity with octave leap (bar 10) ───────────────────
    // G5(e,1.0) → Bb5(s,0.90) → D6(s,0.95) → G5(dq,1.0,att=30) → rest(s)
    // → F5(s,0.85) → D5(e,0.80) → G4(e,0.70)
    Note(freq: Freq.g5, duration: _e, volume: 1.00),
    Note(freq: Freq.bf5, duration: _s, volume: 0.90),
    Note(freq: Freq.c6, duration: _s, volume: 0.95), // D6 approximation via C6
    Note(freq: Freq.g5, duration: _dq, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.70),

    // ── Outro: Resolves to G minor root with final triumph (bar 11) ──────────
    // Bb5(s,0.95) → G5(s,0.90) → F5(e,0.85) → G5(q,1.0,att=30) → rest(e)
    // → G5(e,0.90) → G4(q,1.0,att=25) → rest(e)
    Note(freq: Freq.bf5, duration: _s, volume: 0.95),
    Note(freq: Freq.g5, duration: _s, volume: 0.90),
    Note(freq: Freq.f5, duration: _e, volume: 0.85),
    Note(freq: Freq.g5, duration: _q, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _e),
    Note(freq: Freq.g5, duration: _e, volume: 0.90),
    Note(freq: Freq.g4, duration: _q, volume: 1.00, attackMs: 25),
    Note(freq: Freq.rest, duration: _e),
  ],
);
