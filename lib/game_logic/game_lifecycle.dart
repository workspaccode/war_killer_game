import '../models/character.dart';

class GameLifecycle {
  Character? playerCharacter;

  void startGame(Character character) {
    playerCharacter = character;
    // Game start logic
  }

  void endGame() {
    playerCharacter = null;
    // Game end logic
  }
}
