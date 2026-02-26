import '../note.dart';
import '../track.dart';

// "Starlight Bounce" – main menu theme
// Key: C major | Tempo: 140 BPM | Waveform: square | Style: bright, airy, cheerful
//
// Durations at 140 BPM:
//   sixteenth (s)  = 0.107 s
//   eighth    (e)  = 0.214 s
//   quarter   (q)  = 0.429 s
//   dotted-q  (dq) = 0.643 s
//
// 6 phrases × ~1.71 s each ≈ 10.3 s loop (seamless: last note resolves to C5 root)
const double _s = 0.107;
const double _e = 0.214;
const double _dq = 0.643;

/// Looping menu music – "Starlight Bounce".
/// Play with [MusicEngine.instance.playTrack].
const Track menuTrack = Track(
  waveform: WaveForm.square,
  notes: [
    // ── Phrase A: ascending C-major arc, peak on A5 ────────────────────────
    // C5 → E5 → G5 → A5(accent) → G5 → E5 → C5
    Note(freq: Freq.c5, duration: _e, volume: 0.80),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.a5, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.g5, duration: _s, volume: 0.75),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _e, volume: 0.85),
    Note(freq: Freq.c5, duration: _e, volume: 0.80),

    // ── Phrase B: step-wise descent, bounce back up to E5 ──────────────────
    // B4 → A4 → G4 → A4(accent) → B4 → C5 → E5
    Note(freq: Freq.b4, duration: _e, volume: 0.80),
    Note(freq: Freq.a4, duration: _s, volume: 0.75),
    Note(freq: Freq.g4, duration: _s, volume: 0.70),
    Note(freq: Freq.a4, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.b4, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.85),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),

    // ── Phrase C: upper neighbour figure, chromatic colour with F5 ─────────
    // G5 → A5 → G5 → F5(accent) → E5 → D5 → E5 → G5
    Note(freq: Freq.g5, duration: _e, volume: 0.85),
    Note(freq: Freq.a5, duration: _s, volume: 0.90),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.f5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.g5, duration: _e, volume: 0.85),

    // ── Phrase D: high C6 drop, resolve to G5 area ─────────────────────────
    // C6 → A5 → G5 → E5(accent) → D5 → E5 → G5
    Note(freq: Freq.c6, duration: _e, volume: 1.00),
    Note(freq: Freq.a5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _dq, volume: 0.85, attackMs: 15),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.e5, duration: _s, volume: 0.75),
    Note(freq: Freq.g5, duration: _e, volume: 0.80),
    Note(freq: Freq.g5, duration: _e, volume: 0.80),

    // ── Phrase E: 16th-note run, land on A5 accent, drift down ─────────────
    // E5(s) G5(s) A5(s) C6(s) → A5(accent) → G5 → E5 → D5
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.a5, duration: _s, volume: 0.85),
    Note(freq: Freq.c6, duration: _s, volume: 0.90),
    Note(freq: Freq.a5, duration: _dq, volume: 1.00, attackMs: 20),
    Note(freq: Freq.g5, duration: _s, volume: 0.80),
    Note(freq: Freq.e5, duration: _e, volume: 0.80),
    Note(freq: Freq.d5, duration: _e, volume: 0.75),

    // ── Coda: cadential descent back to C5 root (seamless loop point) ──────
    // E5 → D5 → C5 → B4 → A4(e) → G4(e) → C5(dq, accent) → rest(s)
    Note(freq: Freq.e5, duration: _s, volume: 0.80),
    Note(freq: Freq.d5, duration: _s, volume: 0.75),
    Note(freq: Freq.c5, duration: _s, volume: 0.80),
    Note(freq: Freq.b4, duration: _s, volume: 0.70),
    Note(freq: Freq.a4, duration: _e, volume: 0.75),
    Note(freq: Freq.g4, duration: _e, volume: 0.70),
    Note(freq: Freq.c5, duration: _dq, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: _s),
  ],
);
