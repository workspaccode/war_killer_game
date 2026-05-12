import 'package:flutter/material.dart';
import 'package:war_killer_game/models/character.dart';
import 'package:war_killer_game/models/ninja.dart';
import 'package:war_killer_game/models/water_character.dart';

class SelectCharacterScreen extends StatelessWidget {
  const SelectCharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Character> characters = [
      Ninja(),
      WaterCharacter(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Character'),
      ),
      body: ListView.builder(
        itemCount: characters.length,
        itemBuilder: (context, index) {
          final character = characters[index];
          return ListTile(
            title: Text(character.name),
            onTap: () {
              Navigator.pop(context, character);
            },
          );
        },
      ),
    );
  }
}
