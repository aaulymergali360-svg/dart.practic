
class WarehouseRobot {
  String name;
  int energy;
  int carriedKg = 0;
  bool isCharging;

  WarehouseRobot(this.name)
      : energy = 100,
        isCharging = false;

  WarehouseRobot.charging(this.name)
      : energy = 10,
        isCharging = true;


  bool carry(int kg) {
    if (kg <= 0 || energy <= 0 || isCharging) {
      return false;
    }

    int energyCost = (kg + 4) ~/ 5;

    if (energy < energyCost) {
      return false;
    }

    energy -= energyCost;
    carriedKg += kg;

    return true;
  }

  void startCharging() {
    isCharging = true;
  }

  void charge() {
    if (isCharging && energy < 100) {
      energy += 30;

      if (energy > 100) {
        energy = 100;
      }

      isCharging = false;
    }
  }

  void showInfo() {
    print(
      '$name | $energy | $carriedKg кг | '
      '${isCharging ? "Да" : "Нет"}',
    );
  }
}

void showRobots(List<WarehouseRobot> robots) {
  print('Имя | Энергия | Перенесено | Зарядка');

  for (var robot in robots) {
    robot.showInfo();
  }

  print('----------------------------------------');
}

void main() {
  List<WarehouseRobot> robots = [
    WarehouseRobot('Робот 1'),
    WarehouseRobot('Робот 2'),
    WarehouseRobot('Робот 3'),
    WarehouseRobot('Робот 4'),
    WarehouseRobot.charging('Робот 5'),
  ];

  print('ПЕРВЫЙ РАУНД');

  robots[0].carry(10);
  robots[1].carry(25);
  robots[2].carry(40);
  robots[3].carry(15);
  robots[4].carry(10); 

  showRobots(robots);

 
  print('ВТОРОЙ РАУНД');

  robots[0].startCharging();
  robots[0].charge();

  robots[4].charge();
  robots[4].carry(20);

  robots[1].carry(30);
  robots[2].carry(50);
  robots[3].carry(25);

  showRobots(robots);

  
  print('ТРЕТИЙ РАУНД');

  robots[0].carry(50);
  robots[1].carry(10);
  robots[2].carry(20);
  robots[3].carry(40);
  robots[4].carry(30);

  showRobots(robots);
}
