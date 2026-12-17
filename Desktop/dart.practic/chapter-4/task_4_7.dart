
class GameCharacter {
  String name;
  int health;
  int level;
  int gold;

  GameCharacter(this.name, this.health, this.level, this.gold);

  GameCharacter.beginner(String name)
      : this(name, 100, 1, 0);

  GameCharacter.veteran(String name)
      : this(name, 200, 10, 500);

  void showInfo() {
    print('Имя: $name');
    print('Здоровье: $health');
    print('Уровень: $level');
    print('Золото: $gold');
    print('-------------------------');
  }
}

void main() {
 
  GameCharacter character1 =
      GameCharacter.beginner('Андрфф');

  GameCharacter character2 =
      GameCharacter.veteran('Данинечкф');

  GameCharacter character3 =
      GameCharacter('Кищв', 150, 5, 250);

  character1.showInfo();
  character2.showInfo();
  character3.showInfo();
}