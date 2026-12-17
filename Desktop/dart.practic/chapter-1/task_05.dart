
Map<String, int> machine1 = {
  'water': 500,
  'beans': 100,
  'cups': 0,
};

Map<String, int> machine2 = {
  'water': 300,
  'beans': 50,
  'cups': 0,
};

void makeEspresso(Map<String, int> machine) {
  if (machine['water']! >= 40 &&
      machine['beans']! >= 8) {
    machine['water'] = machine['water']! - 40;
    machine['beans'] = machine['beans']! - 8;
    machine['cups'] = machine['cups']! + 1;

    print('Латте готов!');
  } else {
    print('Недостаточно ресурсов!');
  }
}

void addWater(Map<String, int> machine, int amount) {
  machine['water'] = machine['water']! + amount;
}

void addBeans(Map<String, int> machine, int amount) {
  machine['beans'] = machine['beans']! + amount;
}

void showState(Map<String, int> machine, String name) {
  print('\n$name');
  print('Вода: ${machine['water']} мл');
  print('Зёрна: ${machine['beans']} г');
  print('Приготовлено чашек: ${machine['cups']}');
}

void main() {
  print('=== КОФЕМАШИНА №1 ===');

  makeEspresso(machine1);
  makeEspresso(machine1);
  addWater(machine1, 100);
  showState(machine1, 'Кофемашина №1');

  print('\n=== КОФЕМАШИНА №2 ===');

  makeEspresso(machine2);
  addBeans(machine2, 20);
  makeEspresso(machine2);
  showState(machine2, 'Кофемашина №2');
}
