import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../models/character.dart';
import '../../models/ninja.dart';
import '../../models/water_character.dart';

class SelectCharacterScreen extends StatelessWidget {
  const SelectCharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final characters = <Character>[Ninja(), WaterCharacter()];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.selectCharacterTitle)),
      body: ListView.builder(
        itemCount: characters.length,
        itemBuilder: (context, index) {
          final character = characters[index];
          return ListTile(
            title: Text(character.name),
            subtitle: Text(
              '${l10n.enemyStatHp}: ${character.maxHealth}    ${l10n.enemyStatAtk}: ${character.attackPower}',
            ),
            onTap: () {
              Navigator.pop(context, character);
            },
          );
        },
      ),
    );
  }
}
