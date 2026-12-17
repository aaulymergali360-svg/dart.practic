
String cardNumber = '4276123456789012';
String owner = 'Бека Биг босс';
double balance = 50000.0;
bool isBlocked = false;

void showBalance() {
  print('Баланс карты: $balance тенге');
}

void pay(double amount) {
  if (isBlocked) {
    print('Карта заблокирована!');
  } else if (amount <= 0) {
    print('Некорректная сумма!');
  } else if (balance >= amount) {
    balance -= amount;
    print('Оплата прошла успешно!');
  } else {
    print('Недостаточно средств!');
  }
}

void blockCard() {
  isBlocked = true;
  print('Карта заблокирована.');
}

void main() {
  print('Банковская карта');
  print('Владелец: $owner');
  print('Номер: $cardNumber');

  showBalance();
  pay(5000);
  showBalance();

  blockCard();
}
