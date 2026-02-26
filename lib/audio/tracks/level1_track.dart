import '../note.dart';
import '../track.dart';

// "First Light" – Level 1 in-game theme
// Key: A minor | Tempo: 120 BPM | Waveform: square
//
// Structure: A – A' – B – C – D – cadence  (~12 s loop)
// Volume dynamics: melody accents 1.00, passing tones 0.70–0.85
// Attack envelope on all quarter notes for a softer, less mechanical feel
//
// Durations at 120 BPM:
//   sixteenth (s) = 0.125 s
//   eighth    (e) = 0.250 s
//   quarter   (q) = 0.500 s
const double _s = 0.125;
const double _e = 0.250;
const double _q = 0.500;

const Track level1Track = Track(
  waveform: WaveForm.square,
  notes: [
    // ── Phrase A: The hook (bars 1–2) ────────────────────────────────────────
    // E5 → D5 → C5 descending figure, lands on held A4
    Note(freq: Freq.e5, duration: _e, volume: 1.00),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.95),

    // ── Phrase A' answer (bars 3–4): higher, tension builds ──────────────────
    // Peak on G5, answers back down to sustained C5
    Note(freq: Freq.g5, duration: _e, volume: 1.00),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _q, volume: 0.85, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.b4, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),

    // ── Phrase B: Climb to peak (bars 5–6) ───────────────────────────────────
    // Highest note A5 – emotional apex of the loop
    Note(freq: Freq.a5, duration: _e, volume: 1.00),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.a4, duration: _e, volume: 0.75),

    // ── Phrase C: Development – sequence descent (bars 7–8) ──────────────────
    // Hook motif transposed to D: adds harmonic colour before the return
    Note(freq: Freq.d5, duration: _e, volume: 0.90),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _e, volume: 0.75),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _q, volume: 0.85, attackMs: 15),

    // ── Phrase D: Build-up (bars 9–10) ───────────────────────────────────────
    // Sixteenth-note run A4→C5→E5→G5 launches back to A5 before cadence
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.a5, duration: _q, volume: 1.00, attackMs: 25),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.75),

    // ── Cadence: Resolve to A minor root (bars 11–12) ────────────────────────
    // Stepwise descent B4→A4, ends on a long A4 with soft attack
    Note(freq: Freq.b4, duration: _e, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.d5, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.75),
    Note(freq: Freq.b4, duration: _s, volume: 0.75),
    Note(freq: Freq.a4, duration: _q, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
