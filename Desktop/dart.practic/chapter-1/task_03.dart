
void main() {
  bool isOn = false;
  int brightness = 0;
  String color = 'Красная';

  void showState() {
    print('Состояние лампы: ${isOn ? "Включена" : "Выключена"}');
    print('Яркость: $brightness%');
    print('Цвет: $color');
    print('----------------------');
  }

  void turnOn() {
    isOn = true;
    brightness = 50;
    print('Лампа включена.');
  }

  void setBrightness(int value) {
    if (isOn && value >= 0 && value <= 100) {
      brightness = value;
      print('Яркость установлена: $brightness%');
    } else {
      print('Нельзя изменить яркость!');
    }
  }

  void setColor(String newColor) {
    if (isOn) {
      color = newColor;
      print('Цвет изменён: $color');
    } else {
      print('Сначала включите лампу!');
    }
  }

  void turnOff() {
    isOn = false;
    brightness = 0;
    print('Лампа выключена.');
  }

  showState();

  turnOn();
  showState();

  setBrightness(70);
  showState();

  setColor('Жёлтый');
  showState();

  turnOff();
  showState();

  setBrightness(90);
  showState();

  turnOn();
  showState();
}
