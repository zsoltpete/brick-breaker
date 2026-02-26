import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

import 'note.dart';
import 'note_sequencer.dart';
import 'track.dart';

/// Singleton chiptune music sequencer.
///
/// A single persistent oscillator runs continuously; pitch is changed
/// directly in Hz with [SoLoud.setWaveformFreq] – no base-frequency
/// calibration, no start/stop per note, no click artefacts.
///
/// Supports per-[Track] waveform switching and a simple attack envelope
/// via [Note.attackMs] for more expressive dynamics.
///
/// Low-level timer/note logic lives in [NoteSequencer].
class MusicEngine {
  MusicEngine._();

  static final MusicEngine instance = MusicEngine._();

  final NoteSequencer _sequencer = NoteSequencer();

  AudioSource? _source;
  SoundHandle? _handle;
  WaveForm _currentWaveform = WaveForm.square;

  List<Note> _currentTrack = const [];
  int _noteIndex = 0;

  bool _initialized = false;
  bool _enabled = true;

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  Future<void> init() async {
    if (_initialized) return;
    try {
      await SoLoud.instance.init();
      await _loadWaveform(WaveForm.square);
      _initialized = true;
    } catch (e) {
      debugPrint('[MusicEngine] init failed: $e');
    }
  }

  Future<void> _loadWaveform(WaveForm waveform) async {
    _source = await SoLoud.instance.loadWaveform(waveform, false, 0.5, 0.0);
    _handle = await SoLoud.instance.play(_source!, volume: 0, looping: true);
    _currentWaveform = waveform;
  }

  Future<void> _switchWaveform(WaveForm waveform) async {
    if (_currentWaveform == waveform && _source != null) return;
    final SoundHandle? oldHandle = _handle;
    final AudioSource? oldSource = _source;
    _handle = null;
    _source = null;
    if (oldHandle != null) {
      await SoLoud.instance.stop(oldHandle).catchError((_) {});
    }
    if (oldSource != null) {
      await SoLoud.instance.disposeSource(oldSource).catchError((_) {});
    }
    await _loadWaveform(waveform);
  }

  Future<void> dispose() async {
    _sequencer.cancelTimers();
    final SoundHandle? handle = _handle;
    _handle = null;
    if (handle != null) {
      await SoLoud.instance.stop(handle).catchError((_) {});
    }
    final AudioSource? src = _source;
    _source = null;
    if (src != null) {
      await SoLoud.instance.disposeSource(src).catchError((_) {});
    }
    SoLoud.instance.deinit();
    _initialized = false;
  }

  // ── Public API ────────────────────────────────────────────────────────────

  void setEnabled(bool enabled) {
    if (_enabled == enabled) return;
    _enabled = enabled;
    if (!enabled) {
      _mute();
    } else if (_currentTrack.isNotEmpty) {
      _sequencer.applyNote(
        note: _currentTrack[_noteIndex],
        getHandle: () => _handle,
        getSource: () => _source,
        isReady: () => _initialized,
        isEnabled: () => _enabled,
        onMute: _mute,
      );
    }
  }

  Future<void> playTrack(Track track) async {
    _sequencer.cancelTimers();
    _mute();
    if (_initialized) {
      await _switchWaveform(track.waveform);
    }
    _currentTrack = track.notes;
    _noteIndex = 0;
    if (_initialized) _scheduleNote();
  }

  void stop() {
    _sequencer.cancelTimers();
    _mute();
    _currentTrack = const [];
    _noteIndex = 0;
  }

  /// Called when the app is backgrounded.
  ///
  /// Cancels all active timers and silences the oscillator so that no Dart
  /// callbacks fire against a potentially suspended native audio thread.
  /// The current track position ([_noteIndex]) is preserved so playback can
  /// resume from the same position via [resume].
  void pause() {
    _sequencer.cancelTimers();
    _mute();
  }

  /// Called when the app returns to the foreground.
  ///
  /// Re-initialises SoLoud if the OS has torn it down, then restarts the
  /// sequencer from the last known [_noteIndex].
  Future<void> resume() async {
    if (_currentTrack.isEmpty) return;
    if (!SoLoud.instance.isInitialized) {
      _initialized = false;
      await init();
      if (!_initialized) return;
      await _loadWaveform(_currentWaveform);
    }
    _scheduleNote();
  }

  // ── Private helpers ───────────────────────────────────────────────────────

  void _scheduleNote() {
    _sequencer.scheduleNote(
      track: _currentTrack,
      noteIndex: _noteIndex,
      getHandle: () => _handle,
      getSource: () => _source,
      isReady: () => _initialized,
      isEnabled: () => _enabled,
      onMute: _mute,
      onAdvance: (int nextIndex) {
        _noteIndex = nextIndex;
        _scheduleNote();
      },
    );
  }

  void _mute() => _sequencer.mute(_handle, _initialized);
}
