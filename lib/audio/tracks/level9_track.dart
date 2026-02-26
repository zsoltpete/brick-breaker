import '../note.dart';
import '../track.dart';

// "Inferno Peak" – Level 9 in-game theme (Final Challenge)
// Key: C Phrygian (C Db Eb F G Ab B) – Spanish-influenced darkness
// Tempo: 170 BPM – maximum intensity
//   sixteenth (s)  = 0.0882 s
//   eighth    (e)  = 0.1765 s
//   quarter   (q)  = 0.3529 s
//   dotted-q  (dq) = 0.5294 s
//
// Waveform: saw – harsh, aggressive, cutting through the mix
// Mood: relentless, frenetic, punishing – hardest level, ultimate climax
// Structure: A – B – A'' – C – D – Coda (10 bars, ~9.5 s loop)
// Loopable: last note resolves to root C5 with seamless restart
// Character: dense rhythmic propulsion, high register peaks, minimal rest,
// constant forward momentum – distinct from level 3/6 with Phrygian modality

const double _s = 0.0882; // sixteenth
const double _e = 0.1765; // eighth
const double _q = 0.3529; // quarter
const double _dq = 0.5294; // dotted quarter

/// Looping level-9 music track – "Inferno Peak".
/// Play with [MusicEngine.instance.playTrack].
const Track level9Track = Track(
  waveform: WaveForm.saw,
  notes: [
    // ── Phrase A: explosive opening with Phrygian dark tone (bars 1–2) ─────────────
    // C5(e,1.0,att=20) → Db5(s,0.85) → Eb5(s,0.90) → C5(q,0.95,att=15)
    // → Db5(s,0.80) → C5(s,0.85) → Eb5(e,0.90) → Db5(e,0.85)
    Note(freq: Freq.c5, duration: _e, volume: 1.00, attackMs: 20),
    Note(freq: Freq.d5, duration: _s, volume: 0.85), // Db approximation
    Note(freq: Freq.d5, duration: _s, volume: 0.90),
    Note(freq: Freq.c5, duration: _q, volume: 0.95, attackMs: 15),
    Note(freq: Freq.d5, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.90),
    Note(freq: Freq.d5, duration: _e, volume: 0.85),

    // ── Phrase B: rapid sixteenth-note drive, building intensity (bars 3–4) ───────
    // F5(s) → G5(s) → F5(s) → Eb5(s) → G5(dq,1.0,att=25)
    // → F5(s) → Eb5(s) → C5(e,0.80) → G4(e,0.75)
    Note(freq: Freq.f5, duration: _s, volume: 0.95),
    Note(freq: Freq.g5, duration: _s, volume: 1.00),
    Note(freq: Freq.f5, duration: _s, volume: 0.95),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _dq, volume: 1.00, attackMs: 25),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),

    // ── Phrase A'': darker variation, tightened rhythm (bars 5–6) ───────────────────
    // G5(e,0.90) → F5(s,0.85) → Eb5(s,0.80) → C5(q,0.90,att=20) → rest(s)
    // → G5(s,0.85) → F5(e,0.90) → Eb5(e,0.85)
    Note(freq: Freq.g5, duration: _e, volume: 0.90),
    Note(freq: Freq.f5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.g5, duration: _s, volume: 0.85),
    Note(freq: Freq.f5, duration: _e, volume: 0.90),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),

    // ── Phrase C: staircase ascent with relentless propulsion (bars 7–8) ──────────
    // C5(s) → Eb5(s) → G5(s) → F5(s) → G5(dq,0.95,att=15)
    // → Eb5(s) → C5(s) → G4(e) → C5(e,0.90)
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _dq, volume: 0.95, attackMs: 15),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),
    Note(freq: Freq.c5, duration: _e, volume: 0.90),

    // ── Phrase D: climactic peak, highest register, maximum tension (bars 9) ──────
    // G5(e,1.0) → F5(s,0.90) → G5(s,0.95) → F5(q,0.90,att=20) → rest(s)
    // → Eb5(s,0.85) → C5(e,0.80) → G4(e,0.75)
    Note(freq: Freq.g5, duration: _e, volume: 1.00),
    Note(freq: Freq.f5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.f5, duration: _q, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.g4, duration: _e, volume: 0.75),

    // ── Coda: resolves to root C5 with final intensity burst (bar 10) ──────────────
    // G5(s,0.95) → Eb5(s,0.85) → C5(q,1.0,att=30) → rest(s)
    // → C5(e,0.90) → C5(q,1.0,att=25) → rest(e)
    Note(freq: Freq.g5, duration: _s, volume: 0.95),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.c5, duration: _q, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.c5, duration: _e, volume: 0.90),
    Note(freq: Freq.c5, duration: _q, volume: 1.00, attackMs: 25),
    Note(freq: Freq.rest, duration: _e),
  ],
);
