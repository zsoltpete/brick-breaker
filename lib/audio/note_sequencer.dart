import 'dart:async';

import 'package:flutter_soloud/flutter_soloud.dart';

import 'note.dart';

/// Encapsulates the low-level sequencer logic used by [MusicEngine].
///
/// Handles note scheduling, gap silencing, attack envelopes, and timer
/// lifecycle. [MusicEngine] delegates all timing-sensitive operations here
/// so that the public-facing engine file stays under the 200-line limit.
class NoteSequencer {
  static const double _musicVolume = 0.6;
  static const int _noteGapMs = 8;

  Timer? _noteTimer;
  Timer? _gapTimer;
  Timer? _attackTimer;

  /// Schedules the next note from [track] at [noteIndex].
  ///
  /// [getHandle] and [isReady] are callbacks so the sequencer always reads
  /// the current engine state at callback time rather than stale captured
  /// values. [onMute] silences the oscillator; [onAdvance] is called with
  /// the next note index when the note duration elapses.
  void scheduleNote({
    required List<Note> track,
    required int noteIndex,
    required SoundHandle? Function() getHandle,
    required AudioSource? Function() getSource,
    required bool Function() isReady,
    required bool Function() isEnabled,
    required void Function() onMute,
    required void Function(int nextIndex) onAdvance,
  }) {
    if (track.isEmpty) return;

    final Note note = track[noteIndex];
    applyNote(
      note: note,
      getHandle: getHandle,
      getSource: getSource,
      isReady: isReady,
      isEnabled: isEnabled,
      onMute: onMute,
    );

    final int totalMs = (note.duration * 1000).round();
    final int soundMs = (totalMs - _noteGapMs).clamp(1, totalMs);

    _gapTimer = Timer(Duration(milliseconds: soundMs), onMute);

    _noteTimer = Timer(Duration(milliseconds: totalMs), () {
      final int nextIndex = (noteIndex + 1) % track.length;
      onAdvance(nextIndex);
    });
  }

  /// Applies [note] to the active oscillator via the provided callbacks.
  ///
  /// Sets frequency and volume; handles rests and the soft attack envelope
  /// described by [Note.attackMs].
  void applyNote({
    required Note note,
    required SoundHandle? Function() getHandle,
    required AudioSource? Function() getSource,
    required bool Function() isReady,
    required bool Function() isEnabled,
    required void Function() onMute,
  }) {
    final SoundHandle? handle = getHandle();
    final AudioSource? source = getSource();
    if (handle == null || source == null || !isReady()) return;
    if (!SoLoud.instance.isInitialized) return;

    if (!isEnabled() || note.isRest) {
      onMute();
      return;
    }

    SoLoud.instance.setWaveformFreq(source, note.freq);
    final double targetVol = _musicVolume * note.volume;

    if (note.attackMs > 0) {
      SoLoud.instance.setVolume(handle, targetVol * 0.1);
      _attackTimer = Timer(Duration(milliseconds: note.attackMs), () {
        final SoundHandle? h = getHandle();
        if (h != null && isReady() && SoLoud.instance.isInitialized) {
          SoLoud.instance.setVolume(h, targetVol);
        }
      });
    } else {
      SoLoud.instance.setVolume(handle, targetVol);
    }
  }

  /// Silences the oscillator and cancels any in-flight attack timer.
  void mute(SoundHandle? handle, bool initialized) {
    _attackTimer?.cancel();
    _attackTimer = null;
    if (handle != null && initialized && SoLoud.instance.isInitialized) {
      SoLoud.instance.setVolume(handle, 0);
    }
  }

  /// Cancels all pending timers (note, gap, and attack).
  void cancelTimers() {
    _noteTimer?.cancel();
    _noteTimer = null;
    _gapTimer?.cancel();
    _gapTimer = null;
    _attackTimer?.cancel();
    _attackTimer = null;
  }
}
