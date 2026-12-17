
class GameCharacter {
  String name;
  int health;
  int maxHealth;

  GameCharacter(this.name, this.health, this.maxHealth);

  void takeDamage(int damage) {
    if (damage <= 0) {
      print('Урон должен быть положительным.');
      return;
    }

    health -= damage;

    if (health < 0) {
      health = 0;
    }
  }

  void heal(int amount) {
    if (!isAlive()) {
      print('$name мёртв. Лечение невозможно.');
      return;
    }

    if (amount <= 0) {
      print('Количество лечения должно быть положительным.');
      return;
    }

    health += amount;

    if (health > maxHealth) {
      health = maxHealth;
    }
  }

  bool isAlive() {
    return health > 0;
  }

  void showHealth() {
    print('$name: $health / $maxHealth HP');
  }
}

void main() {
  GameCharacter hero = GameCharacter('Воин', 100, 100);

  print('Начальное здоровье:');
  hero.showHealth();

  print('1. Получил 30 урона');
  hero.takeDamage(30);
  hero.showHealth();

  print('2. Восстановил 20 здоровья');
  hero.heal(20);
  hero.showHealth();

  print('3. Получил 50 урона');
  hero.takeDamage(50);
  hero.showHealth();

  print('4. Восстановил 100 здоровья');
  hero.heal(100);
  hero.showHealth();

  print('5. Получил 150 урона');
  hero.takeDamage(150);
  hero.showHealth();

  print(' Попытка лечения мёртвого персонажа');
  hero.heal(50);
  hero.showHealth();

  print('Персонаж жив: ${hero.isAlive()}');
}
