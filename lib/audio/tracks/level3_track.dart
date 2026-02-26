// "Dark Drive" – Level 3 in-game theme
// Key: E natural minor (E F G A B C D) | BPM: 140 | WaveForm: saw
// Mood: dark, urgent, driving – medium intensity
//
// Durations at 140 BPM:
//   s  (sixteenth)    = 0.107 s
//   e  (eighth)       = 0.214 s
//   q  (quarter)      = 0.429 s
//   dq (dotted quarter) = 0.643 s

import '../note.dart';
import '../track.dart';

/// Looping level-3 music track (~10 s). Play via [MusicEngine.instance.playTrack].
const Track level3Track = Track(
  waveform: WaveForm.saw,
  notes: [
    // --- Phrase A -------------------------------------------------------
    Note(freq: Freq.e5,  duration: 0.214, volume: 1.00),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.e4,  duration: 0.643, volume: 0.80, attackMs: 15),
    Note(freq: Freq.rest, duration: 0.107),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.d5,  duration: 0.214, volume: 0.85),
    Note(freq: Freq.e5,  duration: 0.214, volume: 0.90),

    // --- Phrase A' ------------------------------------------------------
    Note(freq: Freq.g5,  duration: 0.214, volume: 1.00),
    Note(freq: Freq.e5,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.643, volume: 0.85, attackMs: 15),
    Note(freq: Freq.a4,  duration: 0.107, volume: 0.75),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.d5,  duration: 0.214, volume: 0.85),
    Note(freq: Freq.g5,  duration: 0.214, volume: 0.90),

    // --- Phrase B (peak) ------------------------------------------------
    Note(freq: Freq.b5,  duration: 0.214, volume: 1.00),
    Note(freq: Freq.a5,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.g5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.e5,  duration: 0.643, volume: 0.85, attackMs: 15),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.75),
    Note(freq: Freq.g4,  duration: 0.214, volume: 0.75),
    Note(freq: Freq.e4,  duration: 0.214, volume: 0.80),

    // --- Phrase C (development) -----------------------------------------
    Note(freq: Freq.a4,  duration: 0.214, volume: 0.85),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.f5,  duration: 0.643, volume: 0.90, attackMs: 15),
    Note(freq: Freq.e5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.214, volume: 0.85),
    Note(freq: Freq.g4,  duration: 0.214, volume: 0.75),

    // --- Phrase D (build-up) --------------------------------------------
    Note(freq: Freq.e4,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.g4,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.90),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.95),
    Note(freq: Freq.e5,  duration: 0.643, volume: 1.00, attackMs: 20),
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.a4,  duration: 0.214, volume: 0.80),
    Note(freq: Freq.g4,  duration: 0.214, volume: 0.75),

    // --- Coda (resolves to root E4, loopable) ---------------------------
    Note(freq: Freq.d5,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.c5,  duration: 0.107, volume: 0.80),
    Note(freq: Freq.b4,  duration: 0.107, volume: 0.85),
    Note(freq: Freq.a4,  duration: 0.107, volume: 0.75),
    Note(freq: Freq.g4,  duration: 0.214, volume: 0.80),
    Note(freq: Freq.a4,  duration: 0.214, volume: 0.80),
    Note(freq: Freq.e4,  duration: 0.643, volume: 1.00, attackMs: 30),
    Note(freq: Freq.rest, duration: 0.107),
  ],
);
