
class Computer {
  String brand = '';
  int ram = 0;
}

void main() {
  Computer computer1 = Computer();

  computer1.brand = 'Macbook';
  computer1.ram = 42;
  Computer computer2 = computer1;

  computer2.brand = 'Acer';
  computer2.ram = 52;

  print('Первый компьютер:');
  print('Бренд: ${computer1.brand}');
  print('Оозу: ${computer1.ram} ГБ');

  print('Второй компьютер:');
  print('Бренд: ${computer2.brand}');
  print('озу: ${computer2.ram} ГБ');
}
