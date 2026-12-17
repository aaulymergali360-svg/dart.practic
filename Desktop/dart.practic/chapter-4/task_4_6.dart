
class BankAccount {
  String number;
  double balance;
  BankAccount(this.number, double initialBalance) {
    if (initialBalance < 0) {
      balance = 0;
      print('Предупреждение: отрицательный баланс недопустим!');
    } else {
      balance = initialBalance;
    }
  }
  bool deposit(double amount) {
    if (amount <= 0) {
      return false;
    }

    balance += amount;
    return true;
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > balance) {
      return false;
    }

    balance -= amount;
    return true;
  }

  void showInfo() {
    print('Номер счёта: $number');
    print('Баланс: ${balance.toStringAsFixed(2)}');
    print('-------------------------');
  }
}

void main() {
  BankAccount account1 = BankAccount('1001', 500);
  BankAccount account2 = BankAccount('1002', 0);
  BankAccount account3 = BankAccount('1003', -100);

  print('Начальные балансы:');
  account1.showInfo();
  account2.showInfo();
  account3.showInfo();

  print('Снятие 200 со счёта 1001:');
  print(account1.withdraw(200) ? 'Успешно' : 'Ошибка');
  account1.showInfo();
}
