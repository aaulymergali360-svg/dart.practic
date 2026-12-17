
class Client {
  String name = '';
  String phone = '';
}

class BankAccount {
  int number = 0;
  double balance = 0.0;
  String currency = '';
  String owner = '';
}

void main() {
  Client client1 = Client();
  client1.name = 'Ясмин';
  client1.phone = '935793597';

  Client client2 = Client();
  client2.name = 'Аружан';
  client2.phone = '024483379';


  BankAccount account1 = BankAccount();
  account1.number = 10032;
  account1.balance = 544555.50;
  account1.currency = 'EUR';
  account1.owner = client1.name;

  BankAccount account2 = BankAccount();
  account2.number = 14521;
  account2.balance = 1221.33;
  account2.currency = 'USD';
  account2.owner = client2.name;

  BankAccount account3 = BankAccount();
  account3.number = 1033;
  account3.balance = 0671.0;
  account3.currency = 'KZT';
  account3.owner = client1.name;

  List<BankAccount> accounts = [
    account1,
    account2,
    account3
  ];
  print('Владелец — номер — остаток');
  for (BankAccount account in accounts) {
    print(
      '${account.owner} — ${account.number} — '
      '${account.balance} ${account.currency}'
    );
  }
}
