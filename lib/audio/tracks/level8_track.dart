import '../note.dart';
import '../track.dart';

// "Urgent Ascent" – Level 8 in-game theme
// Key: A minor (A C E G)
// Tempo: 140 BPM
//   sixteenth (s)  = 0.107 s
//   eighth    (e)  = 0.214 s
//   quarter   (q)  = 0.429 s
//   dotted-q  (dq) = 0.643 s
//
// Waveform: triangle – warmer, rounded tone
// Mood: energetic, progressively urgent, driving – suits a mid-high difficulty level
// Structure: A – B – A' – C – D – Coda (12 bars, ~10.8 s loop)
// Loopable: last note resolves to rest so loop is seamless
// Character: rising intensity, minor key tension, driving rhythm with syncopated accents

const double _s = 0.107; // sixteenth
const double _e = 0.214; // eighth
const double _q = 0.429; // quarter
const double _dq = 0.643; // dotted quarter

/// Looping level-8 music track – "Urgent Ascent".
/// Play with [MusicEngine.instance.playTrack].
const Track level8Track = Track(
  waveform: WaveForm.triangle,
  notes: [
    // ── Phrase A: dark minor foundation, A–C ascent (bars 1–2) ──────────────────
    // A5(e,0.95) → C5(s,0.80) → E5(s,0.90) → A5(q,1.0,att=20) → rest(s)
    // → A5(s,0.85) → C6(e,0.85) → E5(e,0.80)
    Note(freq: Freq.a5, duration: _e, volume: 0.95),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _q, volume: 1.00, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.c6, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),

    // ── Phrase B: tension builder, leap down and back up (bars 3–4) ──────────────
    // G5(e,0.90) → A5(s,0.85) → E5(s,0.80) → C6(dq,0.95,att=15) → rest(s)
    // → A5(s,0.80) → C6(e,0.85) → E5(e,0.90)
    Note(freq: Freq.g5, duration: _e, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.c6, duration: _dq, volume: 0.95, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _s, volume: 0.80),
    Note(freq: Freq.c6, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.90),

    // ── Phrase A': darker variation, lower register emphasis (bars 5–6) ──────────
    // E5(e,0.85) → C5(s,0.75) → A4(s,0.80) → E5(dq,0.90,att=20) → rest(s)
    // → A5(s,0.85) → C6(e,0.85) → A5(e,0.80)
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.c5, duration: _s, volume: 0.75),
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _dq, volume: 0.90, attackMs: 20),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.c6, duration: _e, volume: 0.85),
    Note(freq: Freq.a5, duration: _e, volume: 0.80),

    // ── Phrase C: rapid staircase, building momentum (bars 7–8) ──────────────────
    // A4(s) → C5(s) → E5(s) → A5(s) → C6(dq,1.0,att=25)
    // → A5(s) → E5(s) → C5(e) → A4(e)
    Note(freq: Freq.a4, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _s, volume: 0.95),
    Note(freq: Freq.c6, duration: _dq, volume: 1.00, attackMs: 25),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.c5, duration: _e, volume: 0.75),
    Note(freq: Freq.a4, duration: _e, volume: 0.70),

    // ── Phrase D: syncopated tension release, syncopated rhythm (bars 9–10) ──────
    // C6(s,0.90) → E5(s,0.85) → A5(s,0.90) → C6(dq,0.95,att=15) → rest(s)
    // → E5(s,0.80) → A5(e,0.85) → C6(e,0.90)
    Note(freq: Freq.c6, duration: _s, volume: 0.90),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.c6, duration: _dq, volume: 0.95, attackMs: 15),
    Note(freq: Freq.rest, duration: _s),
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.a5, duration: _e, volume: 0.85),
    Note(freq: Freq.c6, duration: _e, volume: 0.90),

    // ── Coda: final descent resolves to root (bars 11–12) ───────────────────────
    // A5(s,0.85) → C6(s,0.80) → E5(s,0.85) → C6(s,0.80)
    // → A5(e,0.80) → E5(e,0.75) → A5(q,1.0,att=30) → rest(s)
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.c6, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.85),
    Note(freq: Freq.c6, duration: _s, volume: 0.80),
    Note(freq: Freq.a5, duration: _e, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.75),
    Note(freq: Freq.a5, duration: _q, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
