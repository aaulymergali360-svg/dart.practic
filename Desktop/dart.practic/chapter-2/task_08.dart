
class Computer {
  String brand = '';
  String processor = '';
  int ram = 0;
}

class Smartphone {
  String brand = '';
  String model = '';
  int memoryGb = 0;
}

void main() {
  Computer computer1 = Computer();
  computer1.brand = 'Makbook';
  computer1.processor = 'M4';
  computer1.ram = 512;

  Computer computer2 = Computer();
  computer2.brand = 'Dell';
  computer2.processor = 'AMD Ryzen 8';
  computer2.ram = 256;

  Smartphone phone1 = Smartphone();
  phone1.brand = 'Samsung';
  phone1.model = 'Galaxy Flip 7';
  phone1.memoryGb = 512;

  Smartphone phone2 = Smartphone();
  phone2.brand = 'Apple';
  phone2.model = 'iPhone Duo';
  phone2.memoryGb = 1000;

  List<Object> catalog = [
    computer1,
    computer2,
    phone1,
    phone2
  ];

  print('КАТАЛОГ ТЕХНИКИ:\n');

  for (Object item in catalog) {
    if (item is Computer) {
      print('Компьютер: ${item.brand}');
      print('Процессор: ${item.processor}');
      print('OZY: ${item.ram} ГБ');
    } else if (item is Smartphone) {
      print('Смартфон: ${item.brand} ${item.model}');
      print('Память: ${item.memoryGb} ГБ');
    }
  }
}
