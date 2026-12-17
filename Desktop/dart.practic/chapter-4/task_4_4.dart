
class BankCard {
  String number;
  String owner;
  double balance;

  BankCard(this.number, this.owner, this.balance);
  BankCard.empty(String number, String owner)
      : this(number, owner, 0.0);

  void showInfo() {
    print('Номер карты: $number');
    print('Владелец: $owner');
    print('Баланс: ${balance.toStringAsFixed(2)}');
    print('-------------------------');
  }
}

void main() {
  BankCard card1 = BankCard('4276123456789012', 'Сбина', 15000.0);
  BankCard card2 = BankCard('5487123456789012', 'Я', 25000.0);
  BankCard card3 = BankCard.empty('4111222233334444', 'оабу');
  BankCard card4 = BankCard.empty('5555666677778888', 'вдойво');

  card1.showInfo();
  card2.showInfo();
  card3.showInfo();
  card4.showInfo();
}
