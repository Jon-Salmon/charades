import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:logging/logging.dart';
import 'package:vibration/vibration.dart';

import '../app_lifecycle/app_lifecycle.dart';
import '../settings/settings.dart';
import 'sounds.dart';

class AudioController {
  static final _log = Logger('AudioController');

  final SoLoud _engine;
  final List<SoundHandle?> _voices;
  final Map<SfxType, AudioSource> _sources = {};
  late final Future<void> _preload;

  int _nextVoice = 0;
  int _playbackGeneration = 0;
  bool _disposed = false;
  bool _vibrationsSupported = false;

  SettingsController? _settings;
  AppLifecycleStateNotifier? _lifecycleNotifier;

  /// Allows up to [polyphony] sound effects to overlap. A new effect replaces
  /// the oldest voice once all slots are in use.
  AudioController({int polyphony = 2, SoLoud? engine})
    : assert(polyphony >= 1),
      _engine = engine ?? SoLoud.instance,
      _voices = List.filled(polyphony, null) {
    _preload = _preloadSfx();
    unawaited(_checkVibrationSupport());
  }

  void attachDependencies(
    AppLifecycleStateNotifier lifecycleNotifier,
    SettingsController settingsController,
  ) {
    if (_lifecycleNotifier != lifecycleNotifier) {
      _lifecycleNotifier?.removeListener(_handleAppLifecycle);
      _lifecycleNotifier = lifecycleNotifier;
      lifecycleNotifier.addListener(_handleAppLifecycle);
    }

    if (_settings != settingsController) {
      _settings?.soundsOn.removeListener(_handleSoundSetting);
      _settings = settingsController;
      settingsController.soundsOn.addListener(_handleSoundSetting);
      _handleSoundSetting();
    }
  }

  void dispose() {
    _disposed = true;
    _lifecycleNotifier?.removeListener(_handleAppLifecycle);
    _settings?.soundsOn.removeListener(_handleSoundSetting);
    _stopAllSound();
    _sources.clear();
    unawaited(_engine.deinitAsync().catchError(_logAudioError));
  }

  void playSfx(SfxType type) {
    if (_disposed) return;
    triggerVibration();

    if (_settings?.soundsOn.value == true && !_inBackground) {
      unawaited(_playSfx(type, _playbackGeneration));
    }
  }

  void triggerVibration() {
    if (_vibrationsSupported && _settings?.vibrationsOn.value == true) {
      unawaited(Vibration.vibrate(duration: 100));
    }
  }

  Future<void> _checkVibrationSupport() async {
    try {
      _vibrationsSupported = await Vibration.hasVibrator();
    } catch (error, stackTrace) {
      _log.fine('Vibration is unavailable', error, stackTrace);
    }
  }

  Future<void> _preloadSfx() async {
    try {
      await _engine.init();
      for (final type in SfxType.values) {
        if (_disposed) return;
        final source = await _engine.loadAsset('assets/sfx/${type.filename}');
        if (_disposed) return;
        _sources[type] = source;
      }
    } catch (error, stackTrace) {
      _logAudioError(error, stackTrace);
    }
  }

  Future<void> _playSfx(SfxType type, int generation) async {
    await _preload;
    if (generation != _playbackGeneration || !_engine.isInitialized) return;
    final source = _sources[type];
    if (source == null) return;

    final slot = _nextVoice;
    _nextVoice = (_nextVoice + 1) % _voices.length;
    final previous = _voices[slot];
    _voices[slot] = null;

    SoundHandle? handle;
    try {
      if (previous != null) _stopVoice(previous);
      // Seek before unpausing so that the part before the offset stays silent.
      handle = _engine.play(
        source,
        volume: soundTypeToVolume(type),
        paused: true,
      );
      _voices[slot] = handle;
      await _engine.seek(handle, soundTypeToSkip(type));
      if (_voices[slot] == handle) _engine.setPause(handle, false);
    } catch (error, stackTrace) {
      if (handle != null && _voices[slot] == handle) {
        _voices[slot] = null;
        _stopVoice(handle);
      }
      _logAudioError(error, stackTrace);
    }
  }

  bool get _inBackground => switch (_lifecycleNotifier?.value) {
    AppLifecycleState.paused ||
    AppLifecycleState.detached ||
    AppLifecycleState.hidden => true,
    _ => false,
  };

  void _handleAppLifecycle() {
    if (_inBackground) _stopAllSound();
  }

  void _handleSoundSetting() {
    if (_settings?.soundsOn.value == false) _stopAllSound();
  }

  void _stopVoice(SoundHandle handle) {
    if (_engine.getIsValidVoiceHandle(handle)) {
      unawaited(_engine.stop(handle).catchError(_logAudioError));
    }
  }

  void _stopAllSound() {
    _playbackGeneration++;
    _voices.fillRange(0, _voices.length, null);
    if (_engine.isInitialized) _engine.stopAll();
  }

  void _logAudioError(Object error, StackTrace stackTrace) {
    if (!_disposed) {
      _log.warning('Sound effect operation failed', error, stackTrace);
    }
  }
}
