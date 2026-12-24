import 'dart:async';

import 'package:charades/audio/audio_controller.dart';
import 'package:charades/audio/sounds.dart';
import 'package:charades/settings/persistence/memory_settings_persistence.dart';
import 'package:charades/settings/settings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestSource extends Fake implements AudioSource {
  _TestSource(this.soundPath);

  @override
  final String soundPath;
}

class _TestSoLoud extends Fake implements SoLoud {
  @override
  bool isInitialized = false;
  final loaded = <String>[];
  final played = <String>[];
  final startPaused = <bool>[];
  final offsets = <Duration>[];
  final resumed = <SoundHandle>[];
  final seeks = <Completer<void>>[];
  int stopAllCalls = 0;

  @override
  Future<void> init({
    PlaybackDevice? device,
    bool automaticCleanup = false,
    int sampleRate = 44100,
    int bufferSize = 2048,
    Channels channels = Channels.stereo,
    bool lowLatency = true,
    AndroidAAudioAttributes androidAAudioAttributes =
        AndroidAAudioAttributes.mediaMusic,
    LinuxAudioBackend linuxAudioBackend = LinuxAudioBackend.auto,
    int? devicePeriodFrames,
    int? renderAheadFrames,
  }) async {
    isInitialized = true;
  }

  @override
  Future<AudioSource> loadAsset(
    String key, {
    LoadMode mode = LoadMode.memory,
    AssetBundle? assetBundle,
    bool autoDispose = false,
  }) async {
    loaded.add(key);
    return _TestSource(key);
  }

  @override
  SoundHandle play(
    AudioSource sound, {
    int busId = 0,
    double volume = 1,
    double pan = 0,
    bool paused = false,
    bool looping = false,
    Duration loopingStartAt = Duration.zero,
    Duration? loopingEndAt,
    int? loopingStartOffsetAt,
    int? loopingEndOffsetAt,
    double scale = 1,
    Duration fadeIn = Duration.zero,
    PreservePitchMode? preservePitch,
  }) {
    startPaused.add(paused);
    played.add(sound.soundPath);
    return SoundHandle(played.length);
  }

  @override
  Future<void> seek(
    SoundHandle handle,
    Duration time, {
    Duration fade = Duration.zero,
  }) {
    offsets.add(time);
    final seek = Completer<void>();
    seeks.add(seek);
    return seek.future;
  }

  @override
  void setPause(
    SoundHandle handle,
    bool pause, {
    Duration fade = Duration.zero,
  }) {
    if (!pause) resumed.add(handle);
  }

  @override
  void stopAll({Duration fadeOut = Duration.zero}) {
    stopAllCalls++;
  }

  @override
  void setInaudibleBehavior(SoundHandle handle, bool mustTick, bool kill) {}

  @override
  Future<void> deinitAsync() async {
    isInitialized = false;
  }
}

void main() {
  testWidgets('seeks before playback and does not resume after muting', (
    tester,
  ) async {
    final engine = _TestSoLoud();
    final audio = AudioController(engine: engine);
    final lifecycle = ValueNotifier(AppLifecycleState.resumed);
    final settings = SettingsController(store: MemoryOnlySettingsPersistence());
    audio.attachDependencies(lifecycle, settings);
    addTearDown(() {
      audio.dispose();
      lifecycle.dispose();
    });

    await tester.pump();
    expect(engine.loaded, ['assets/sfx/ping.mp3', 'assets/sfx/woosh.mp3']);
    expect(engine.isInitialized, isTrue);
    expect(settings.soundsOn.value, isTrue);

    audio.playSfx(SfxType.ping);
    await tester.pump();
    expect(engine.played, ['assets/sfx/ping.mp3']);
    expect(engine.startPaused, [true]);
    expect(engine.offsets, [const Duration(milliseconds: 150)]);
    expect(engine.resumed, isEmpty);

    engine.seeks.first.complete();
    await tester.pump();
    expect(engine.resumed, [const SoundHandle(1)]);

    audio.playSfx(SfxType.woosh);
    await tester.pump();
    expect(engine.played.last, 'assets/sfx/woosh.mp3');
    expect(engine.offsets.last, const Duration(milliseconds: 350));

    settings.toggleSoundsOn();
    expect(engine.stopAllCalls, 1);
    engine.seeks.last.complete();
    await tester.pump();
    expect(engine.resumed, [const SoundHandle(1)]);
  });
}
