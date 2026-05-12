# War Killer Game

لعبة 3D action / RPG مبنية بـ Flutter — اختر شخصية، حارب أعداء، تقدّم في المستويات.

A 3D action / RPG game built with Flutter — pick a character, fight enemies, level up.

## Status

Early prototype. Core scaffolding (routing, character models, 3D rendering via `flutter_cube`, Riverpod state management, persistence) is in place. Combat, enemies, maps, audio, and assets are roadmap items.

See [خطة التطوير](../.claude/plans/resilient-launching-flamingo.md) for the full roadmap.

## Stack

- **Flutter** ^3.8.1 (Dart SDK)
- **flutter_cube** — 3D model rendering
- **flutter_riverpod** — state management
- **shared_preferences** — local persistence

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d windows   # or android / ios / macos / linux
```

## Project Structure

```
lib/
├── main.dart                    routing + screens entry
├── constants/                   game constants (move step, camera, etc.)
├── models/                      Character, Ninja, WaterCharacter
├── data/                        PlayerProfile (persistable)
├── state/                       Riverpod notifiers
├── game_logic/                  GameLifecycle
├── maps/                        GameMap
├── settings/                    GameSettings
└── screens/                     UI screens
```

## Platforms

Android · iOS · Windows · macOS · Linux · Web (Flutter cross-platform).
