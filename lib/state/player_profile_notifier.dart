import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/player_profile.dart';

class PlayerProfileNotifier extends StateNotifier<PlayerProfile> {
  PlayerProfileNotifier()
    : super(PlayerProfile(playerName: 'Player')) {
    _load();
  }

  static const String _storageKey = 'player_profile_v1';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      state = PlayerProfile.fromJson(map);
    } on FormatException {
      // Corrupt blob — keep defaults.
    }
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(state.toJson()));
  }

  Future<void> rename(String newName) async {
    state = state.copyWith(playerName: newName);
    await _persist();
  }

  Future<void> gainExp(int amount) async {
    state.gainExp(amount);
    state = state.copyWith();
    await _persist();
  }

  Future<void> recordScore(int score) async {
    state.recordScore(score);
    state = state.copyWith();
    await _persist();
  }

  Future<void> reset() async {
    state = PlayerProfile(playerName: state.playerName);
    await _persist();
  }
}

final playerProfileProvider =
    StateNotifierProvider<PlayerProfileNotifier, PlayerProfile>(
      (ref) => PlayerProfileNotifier(),
    );
