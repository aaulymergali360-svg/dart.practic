
void main() {
  Map<String, dynamic> robot = {
    'name': 'R2',
    'batteryLevel': 85,
    'isCleaning': false,
    'dustLevel': 40.5,
  };

 
  Map<String, dynamic> card = {
    'number': '4276123456789012',
    'owner': 'Бека Бигбос',
    'balance': 50000.0,
    'isBlocked': false,
  };

  Map<String, dynamic> character = {
    'name': 'Линк',
    'level': 67,
    'health': 420,
    'isAlive': true,
  };

 
  void startCleaning() {
    robot['isCleaning'] = true;
    print('Робот начал уборку.');
  }

  void chargeRobot() {
    robot['batteryLevel'] = 100;
    print('Робот зарядился.');
  }

  void stopCleaning() {
    robot['isCleaning'] = false;
    print('Робот остановил уборку.');
  }

  
  void checkBalance() {
    print('Баланс: ${card['balance']} тенге');
  }

  void pay(double amount) {
    if (card['isBlocked'] == true) {
      print('Карта заблокирована!');
    } else if (card['balance'] >= amount && amount > 0) {
      card['balance'] -= amount;
      print('Оплата прошла успешно.');
    } else {
      print('Недостаточно средств.');
    }
  }

  void blockCard() {
    card['isBlocked'] = true;
    print('Карта заблокирована.');
  }

  
  void attack() {
    print('${character['name']} атакует!');
  }

  void heal() {
    character['health'] = 100;
    print('Здоровье восстановлено.');
  }

  void takeDamage(int damage) {
    character['health'] -= damage;

    if (character['health'] <= 0) {
      character['health'] = 0;
      character['isAlive'] = false;
    }
  }
  print('=== РОБОТ-ПЫЛЕСОС ===');
  print(robot);
  startCleaning();
  stopCleaning();
  chargeRobot();

  print('\n=== БАНКОВСКАЯ КАРТА ===');
  print(card);
  checkBalance();
  pay(5000);
  blockCard();

  print('\n=== ИГРОВОЙ ПЕРСОНАЖ ===');
  print(character);
  attack();
  takeDamage(30);
  print('Здоровье: ${character['health']}');
  heal();
}
