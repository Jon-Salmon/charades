import 'package:shared_preferences/shared_preferences.dart';

import 'settings_persistence.dart';

/// An implementation of [SettingsPersistence] that uses
/// `package:shared_preferences`.
class LocalStorageSettingsPersistence extends SettingsPersistence {
  final Future<SharedPreferences> instanceFuture = SharedPreferences.getInstance();

  @override
  Future<bool> getSoundsOn({required bool defaultValue}) async {
    final prefs = await instanceFuture;
    return prefs.getBool('soundsOn') ?? defaultValue;
  }

  @override
  Future<void> saveSoundsOn(bool value) async {
    final prefs = await instanceFuture;
    await prefs.setBool('soundsOn', value);
  }

  @override
  Future<bool> getVibrationsOn({required bool defaultValue}) async {
    final prefs = await instanceFuture;
    return prefs.getBool('vibrationsOn') ?? defaultValue;
  }

  @override
  Future<void> saveVibrationsOn(bool value) async {
    final prefs = await instanceFuture;
    await prefs.setBool('vibrationsOn', value);
  }

  @override
  Future<bool> getHasSeenHowToPlay({required bool defaultValue}) async {
    final prefs = await instanceFuture;
    return prefs.getBool('hasSeenHowToPlay') ?? defaultValue;
  }

  @override
  Future<void> saveHasSeenHowToPlay(bool value) async {
    final prefs = await instanceFuture;
    await prefs.setBool('hasSeenHowToPlay', value);
  }

  @override
  Future<String?> getLanguageCode() async {
    final prefs = await instanceFuture;
    return prefs.getString('languageCode');
  }

  @override
  Future<void> saveLanguageCode(String languageCode) async {
    final prefs = await instanceFuture;
    await prefs.setString('languageCode', languageCode);
  }
}
