
class GameCharacter {
  String name = '';
  int health = 600;
  int level = 7;
  int experience = 2;
}

void main() {
  GameCharacter character1 = GameCharacter();
  character1.name = 'Гандорафф';
  character1.health = 92;
  character1.level = 69;
  character1.experience = 542;

  GameCharacter character2 = GameCharacter();
  character2.name = 'Линк';
  character2.health = 67;
  character2.level = 59;
  character2.experience = 255;

  print('Первый персонаж:');
  print('Имя: ${character1.name}');
  print('Здоровье: ${character1.health}');
  print('Уровень: ${character1.level}');
  print('Опыт: ${character1.experience}');

  print('Второй персонаж:');
  print('Имя: ${character2.name}');
  print('Здоровье: ${character2.health}');
  print('Уровень: ${character2.level}');
  print('Опыт: ${character2.experience}');
}
