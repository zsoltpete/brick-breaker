import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Singleton sound-effects player.
///
/// Call [init] AFTER [MusicEngine.init] (SoLoud is already running).
/// Uses [SoLoud.setWaveformFreq] for accurate Hz-level pitch control.
class SfxEngine {
  SfxEngine._();

  static final SfxEngine instance = SfxEngine._();

  static const double _sfxVolume = 0.9;

  AudioSource? _source;
  bool _initialized = false;
  bool _enabled = true;
  Timer? _glissandoTimer;

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  /// Must be called AFTER [MusicEngine.init] so SoLoud is already running.
  Future<void> init() async {
    if (_initialized) return;
    try {
      _source = await SoLoud.instance.loadWaveform(
        WaveForm.square,
        false,
        0.5,
        0.0,
      );
      _initialized = true;
    } catch (e) {
      debugPrint('[SfxEngine] init failed: $e');
    }
  }

  Future<void> dispose() async {
    _glissandoTimer?.cancel();
    _glissandoTimer = null;
    final src = _source;
    _source = null;
    if (src != null) {
      await SoLoud.instance.disposeSource(src).catchError((_) {});
    }
    _initialized = false;
  }

  // ── Public API ────────────────────────────────────────────────────────────

  void setEnabled(bool enabled) => _enabled = enabled;

  /// Cancels any in-flight glissando timer.
  ///
  /// Must be called when the app is backgrounded so the [Timer.periodic]
  /// does not fire against a suspended native audio thread.
  void pause() {
    _glissandoTimer?.cancel();
    _glissandoTimer = null;
  }

  /// Short square-wave burst: 880 Hz → 440 Hz over 80 ms.
  Future<void> playBrickHit() => _playBurst(880.0, 80);

  /// Descending glissando 400 Hz → 100 Hz over 500 ms.
  Future<void> playBallLost() => _playGlissando(
        startFreq: 400.0,
        endFreq: 100.0,
        durationMs: 500,
      );

  /// Ascending arpeggio C5–E5–G5–C6.
  Future<void> playLevelClear() => _playArpeggio(
        const [523.25, 659.25, 783.99, 1046.50],
        noteDurationMs: 150,
      );

  /// Descending arpeggio G4–E4–C4–G3.
  Future<void> playGameOver() => _playArpeggio(
        const [392.00, 329.63, 261.63, 196.00],
        noteDurationMs: 300,
      );

  // ── Internals ─────────────────────────────────────────────────────────────

  Future<void> _playBurst(double freq, int durationMs) async {
    if (!_canPlay) return;
    try {
      final src = _source!;
      SoLoud.instance.setWaveformFreq(src, freq);
      final handle = await SoLoud.instance.play(src, volume: _sfxVolume);
      Timer(Duration(milliseconds: durationMs), () {
        SoLoud.instance.stop(handle).catchError((_) {});
      });
    } catch (e) {
      debugPrint('[SfxEngine] _playBurst error: $e');
    }
  }

  Future<void> _playGlissando({
    required double startFreq,
    required double endFreq,
    required int durationMs,
  }) async {
    if (!_canPlay) return;
    // Cancel any in-flight glissando before starting a new one.
    _glissandoTimer?.cancel();
    _glissandoTimer = null;
    try {
      final src = _source!;
      SoLoud.instance.setWaveformFreq(src, startFreq);
      final handle = await SoLoud.instance.play(src, volume: _sfxVolume * 0.8);

      const int steps = 10;
      final int stepMs = durationMs ~/ steps;
      final double freqStep = (endFreq - startFreq) / steps;
      int step = 0;

      _glissandoTimer = Timer.periodic(Duration(milliseconds: stepMs), (timer) {
        step++;
        if (step >= steps) {
          timer.cancel();
          _glissandoTimer = null;
          SoLoud.instance.stop(handle).catchError((_) {});
          return;
        }
        SoLoud.instance.setWaveformFreq(src, startFreq + freqStep * step);
      });
    } catch (e) {
      debugPrint('[SfxEngine] _playGlissando error: $e');
    }
  }

  Future<void> _playArpeggio(
    List<double> freqs, {
    required int noteDurationMs,
  }) async {
    if (!_canPlay) return;
    for (final freq in freqs) {
      try {
        final src = _source!;
        SoLoud.instance.setWaveformFreq(src, freq);
        final handle = await SoLoud.instance.play(src, volume: _sfxVolume);
        await Future<void>.delayed(Duration(milliseconds: noteDurationMs));
        await SoLoud.instance.stop(handle).catchError((_) {});
      } catch (e) {
        debugPrint('[SfxEngine] _playArpeggio error: $e');
      }
    }
  }

  bool get _canPlay => _enabled && _initialized && _source != null;
}
