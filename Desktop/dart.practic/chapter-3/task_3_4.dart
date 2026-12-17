
class BankAccount {
  int number;
  double balance;
  BankAccount(this.number, this.balance);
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

  void showBalance() {
    print('Счёт №$number. Баланс: ${balance.toStringAsFixed(2)}');
  }
}

void main() {
  BankAccount account = BankAccount(1002, 10042.5);

  print('Начальный баланс:');
  account.showBalance();

 
  print('1. Пополнение : ${account.deposit(600)}');
  account.showBalance();

  print('2. Снятие : ${account.withdraw(3009)}');
  account.showBalance();

  print('3. Снятие : ${account.withdraw(420000)}');
  account.showBalance();


  print('4. Пополнение : ${account.deposit(0)}');
  account.showBalance();

  print('5. Снятие : ${account.withdraw(0)}');
  account.showBalance();

  print('6. Пополнение : ${account.deposit(-300)}');
  account.showBalance();
}
