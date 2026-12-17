
class SmartLamp {
  bool isOn = false;
  int brightness = 0;
  String color = 'белый';
  void turnOn() {
    isOn = true;
  }
  void turnOff() {
    isOn = false;
    brightness = 0;
  }

  void setBrightness(int value) {
    if (!isOn) {
      print('Нельзя изменить яркость: лампа выключена.');
      return;
    }

    if (value < 0 || value > 100) {
      print('Яркость должна быть от 0 до 1000.');
      return;
    }

    brightness = value;
  }

  void setColor(String newColor) {
    color = newColor;
  }

  void describe() {
    print(
      'Лампа: ${isOn ? "включена" : "выключена"}, '
      'яркость: $brightness%, цвет: $color',
    );
  }
}
void main() {
  SmartLamp lamp = SmartLamp();

  print('Начальное состояние:');
  lamp.describe();

  print('1. Включить лампу');
  lamp.turnOn();
  lamp.describe();

  print('2. Установить яркость 50');
  lamp.setBrightness(70);
  lamp.describe();

  print('3. Сменить цвет на жёлтый');
  lamp.setColor('жёлтый');
  lamp.describe();

  print('4. Выключить лампу');
  lamp.turnOff();
  lamp.describe();

  print('5. Установить яркость 70');
  lamp.setBrightness(40);
  lamp.describe();

  print('6. Включить лампу');
  lamp.turnOn();
  lamp.describe();
}
