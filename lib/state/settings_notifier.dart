import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/game_constants.dart';
import '../settings/game_settings.dart';

class SettingsNotifier extends StateNotifier<GameSettings> {
  SettingsNotifier()
    : super(
        GameSettings(
          musicVolume: GameConstants.defaultMusicVolume,
          soundEffectsVolume: GameConstants.defaultSfxVolume,
        ),
      ) {
    _load();
  }

  static const String _musicKey = 'settings_music_volume_v1';
  static const String _sfxKey = 'settings_sfx_volume_v1';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final music = prefs.getDouble(_musicKey);
    final sfx = prefs.getDouble(_sfxKey);
    if (music == null && sfx == null) return;
    state = GameSettings(
      musicVolume: music ?? state.musicVolume,
      soundEffectsVolume: sfx ?? state.soundEffectsVolume,
    );
  }

  Future<void> setMusicVolume(double volume) async {
    final clamped = volume.clamp(0.0, 1.0);
    state = GameSettings(
      musicVolume: clamped,
      soundEffectsVolume: state.soundEffectsVolume,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_musicKey, clamped);
  }

  Future<void> setSfxVolume(double volume) async {
    final clamped = volume.clamp(0.0, 1.0);
    state = GameSettings(
      musicVolume: state.musicVolume,
      soundEffectsVolume: clamped,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_sfxKey, clamped);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, GameSettings>(
      (ref) => SettingsNotifier(),
    );
