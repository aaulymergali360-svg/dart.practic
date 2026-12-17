
class Smartphone {
  String brand;
  String model;
  int memoryGb;
  bool isOn = false;
  Smartphone(this.brand, this.model, this.memoryGb);

  void showInfo() {
    print('Марка: $brand');
    print('Модель: $model');
    print('Память: $memoryGb ГБ');
    print('Состояние: ${isOn ? "Включён" : "Выключен"}');
    print('----------------------');
  }
}

void main() {
  Smartphone phone1 = Smartphone('Грушафон', 'Про макс 42', 1000);
  Smartphone phone2 = Smartphone('Витёк', 'икспиксмакс', 672);
  Smartphone phone3 = Smartphone('Ксяома', 'великая китайская партия', 000000000003);
  phone1.showInfo();
  phone2.showInfo();
  phone3.showInfo();
}
