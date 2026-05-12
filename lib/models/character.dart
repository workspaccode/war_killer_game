class Character {
  Character({
    required this.name,
    required this.maxHealth,
    required this.attackPower,
    int? currentHealth,
  }) : currentHealth = currentHealth ?? maxHealth;

  final String name;
  final int maxHealth;
  final int attackPower;
  int currentHealth;

  bool get isAlive => currentHealth > 0;

  int get health => maxHealth;

  void takeDamage(int amount) {
    if (amount <= 0) return;
    currentHealth = (currentHealth - amount).clamp(0, maxHealth);
  }

  void heal(int amount) {
    if (amount <= 0) return;
    currentHealth = (currentHealth + amount).clamp(0, maxHealth);
  }

  void resetHealth() {
    currentHealth = maxHealth;
  }
}
