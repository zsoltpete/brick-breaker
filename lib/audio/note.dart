/// A single musical note for the chiptune sequencer.
class Note {
  const Note({
    required this.freq,
    required this.duration,
    this.volume = 1.0,
    this.attackMs = 0,
  });

  /// Frequency in Hz. Set to [Freq.rest] (0) for silence.
  final double freq;

  /// Duration in seconds.
  final double duration;

  /// Volume multiplier applied on top of the engine's global volume (0.0–1.0).
  /// Use values < 1.0 for passing tones and > 0.9 for accented melody notes.
  final double volume;

  /// Soft-attack duration in milliseconds. The engine starts the note at 10%
  /// volume and ramps to [volume] after this many ms, simulating a gentle
  /// envelope. Use 15–30 ms on sustained quarter notes and longer.
  final int attackMs;

  bool get isRest => freq <= 0;
}

/// Standard equal-temperament note frequencies in Hz.
abstract final class Freq {
  // Octave 3
  static const double g3 = 196.00;
  static const double a3 = 220.00;
  static const double b3 = 246.94;

  // Octave 4
  static const double c4 = 261.63;
  static const double d4 = 293.66;
  static const double e4 = 329.63;
  static const double f4 = 349.23;
  static const double g4 = 392.00;
  static const double a4 = 440.00;
  static const double bf4 = 466.16;
  static const double b4 = 493.88;

  // Octave 5
  static const double c5 = 523.25;
  static const double d5 = 587.33;
  static const double e5 = 659.25;
  static const double f5 = 698.46;
  static const double g5 = 783.99;
  static const double a5 = 880.00;
  static const double bf5 = 932.33;
  static const double b5 = 987.77;

  // Octave 6
  static const double c6 = 1046.50;

  /// Silence sentinel – use in Note to represent a rest.
  static const double rest = 0;
}
