
void main() {
  String article = 'FUKEE098';
  int quantity = 20;
  String location = 'Склад №8';
  String condition = 'Новый';

  void receiveGoods(int amount) {
    quantity += amount;
    print('Принято товара: $amount шт.');
  }

  void writeOffGoods(int amount) {
    if (amount > 0 && amount <= quantity) {
      quantity -= amount;
      print('Списано товара: $amount шт.');
    } else {
      print('Ошибка списания!');
    }
  }

  void checkStock() {
    print('Остаток товара: $quantity шт.');
  }

  void moveGoods(String newLocation) {
    location = newLocation;
    print('Товар перемещён на: $location');
  }

  print('=== СКЛАДСКОЙ УЧЁТ ===');
  print('Артикул: $article');
  print('Количество: $quantity шт.');
  print('Место хранения: $location');
  print('Состояние: $condition');

  print('\n=== ОПЕРАЦИИ ===');

  receiveGoods(10);
  writeOffGoods(5);
  checkStock();
  moveGoods('Склад №2');

  print('\n=== ИТОГ ===');
  checkStock();
  print('Место хранения: $location');
}
