
class CoffeeMachine {
  int waterMl = 0;
  int beansG = 0;
  int cupsMade = 0;

  void addWater(int amount) {
    waterMl += amount;
  }

  void addBeans(int amount) {
    beansG += amount;
  }

  bool makeEspresso() {
    if (waterMl < 40 || beansG < 8) {
      return false;
    }

    waterMl -= 40;
    beansG -= 8;
    cupsMade++;

    return true;
  }
}

void main() {
  CoffeeMachine machine = CoffeeMachine();

  machine.addWater(100);
  machine.addBeans(20);

  print('Попытка приготовить кофе:');

  if (machine.makeEspresso()) {
    print('Латте приготовлен!');
  } else {
    print('Недостаточно ресурсов!');
  }

  print('Вторая попытка:');

  if (machine.makeEspresso()) {
    print('Латте приготовлен!');
  } else {
    print('Недостаточно ресурсов!');
  }

  print('Третья попытка:');
  if (machine.makeEspresso()) {
    print('Латте приготовлен!');
  } else {
    print('Недостаточно ресурсов!');
  }
  print('Состояние кофемашины:');
  print('Вода: ${machine.waterMl} мл');
  print('Зёрна: ${machine.beansG} г');
  print('Приготовлено чашек: ${machine.cupsMade}');
}
