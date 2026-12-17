
int waterMl = 500;
int beansG = 100;
int cupsMade = 0;

void addWater(int amount) {
  waterMl += amount;
  print('Добавлено воды: $amount мл');
}

void addBeans(int amount) {
  beansG += amount;
  print('Добавлено зёрен: $amount г');
}

void makeLatte() {
  if (waterMl >= 40 && beansG >= 8) {
    waterMl -= 40;
    beansG -= 8;
    cupsMade++;

    print('Латте готов!');
  } else {
    print('Недостаточно ресурсов!');
  }
}

void showState() {
  print('\n=== СОСТОЯНИЕ КОФЕМАШИНЫ ===');
  print('Вода: $waterMl мл');
  print('Кофейные зёрна: $beansG г');
  print('Приготовлено чашек: $cupsMade');
}

void main() {
  showState();

  makeLatte();
  makeLatte();

  addWater(200);
  addBeans(50);

  makeLatte();

  showState();
}

