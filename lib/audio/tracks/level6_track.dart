import '../note.dart';
import '../track.dart';

// "Molten Core" – Level 6 in-game theme
// Key: G Aeolian (G A B C D E F using natural notes) | Tempo: 145 BPM | Waveform: saw
// Mood: intense, dark, menacing – higher difficulty than level 3
//
// Durations at 145 BPM:
//   s  (sixteenth)    = 0.1034 s
//   e  (eighth)       = 0.2069 s
//   q  (quarter)      = 0.4138 s
//   dq (dotted quarter) = 0.6207 s
//
// Structure: A – A' – B – C – D – Coda (~11 s loop, 16 bars)
// Loopable: last note resolves to root G4, seamless loop restart
// Character: aggressive saw-wave drive with menacing low-register opens,
// climax peaks on high D5, distinct melodic shape from level 3.

const double _s = 0.1034; // sixteenth
const double _e = 0.2069; // eighth
const double _q = 0.4138; // quarter
const double _dq = 0.6207; // dotted quarter

/// Looping level-6 music track – "Molten Core".
/// Play with [MusicEngine.instance.playTrack].
const Track level6Track = Track(
  waveform: WaveForm.saw,
  notes: [
    // ── Phrase A: ominous open with low G4, climbing unease (bars 1–2) ───────────
    // G4 hold → leap to D5 → fall back through C5, B4 with rhythmic tension
    Note(freq: Freq.g4, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.d5, duration: _e, volume: 0.90),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _s, volume: 0.85),
    Note(freq: Freq.g4, duration: _q, volume: 0.85, attackMs: 15),
    Note(freq: Freq.a4, duration: _s, volume: 0.75),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),

    // ── Phrase A': answer phrase escalates tension further (bars 3–4) ────────────
    // D5 peak → rapid descent through Bb4, G4 → hold on low G4 with weight
    Note(freq: Freq.d5, duration: _e, volume: 1.00),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _q, volume: 0.80, attackMs: 15),
    Note(freq: Freq.g4, duration: _s, volume: 0.75),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.90),

    // ── Phrase B: climactic peak at high F5, menacing intensity (bars 5–6) ───────
    // F5 peak accent → descent through D5, C5 → aggressive stutter on B4
    Note(freq: Freq.f5, duration: _e, volume: 1.00),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _dq, volume: 0.90, attackMs: 20),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.85),
    Note(freq: Freq.d5, duration: _e, volume: 0.85),

    // ── Phrase C: rhythmic drive with syncopation, G5 accent (bars 7–8) ──────────
    // G5 bright moment → descent through F5, D5 → low Bb4 pedal point
    Note(freq: Freq.g5, duration: _e, volume: 0.95),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.a4, duration: _q, volume: 0.75, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.g4, duration: _s, volume: 0.75),
    Note(freq: Freq.a4, duration: _e, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.85),

    // ── Phrase D: sixteenth-note propulsive run leading to climax (bars 9–10) ────
    // G4 → Bb4 → D5 → F5 staircase → high G5 peak with strong attack
    Note(freq: Freq.g4, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _s, volume: 0.85),
    Note(freq: Freq.d5, duration: _s, volume: 0.90),
    Note(freq: Freq.f5, duration: _s, volume: 0.95),
    Note(freq: Freq.g5, duration: _dq, volume: 1.00, attackMs: 25),
    Note(freq: Freq.f5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.a4, duration: _e, volume: 0.75),

    // ── Coda: resolves with dark descent to root G4, loop-ready (bars 11–12) ─────
    // D5 → Bb4 → G4 → F4 stepwise descent → final G4 root landing
    Note(freq: Freq.d5, duration: _e, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.g4, duration: _q, volume: 0.90, attackMs: 15),
    Note(freq: Freq.f4, duration: _s, volume: 0.75),
    Note(freq: Freq.g4, duration: _s, volume: 0.80),
    Note(freq: Freq.g4, duration: _dq, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
