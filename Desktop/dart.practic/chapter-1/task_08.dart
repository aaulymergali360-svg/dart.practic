void main() {
  double temperature = -13;
  double targetTemperature = 42;
  bool heaterOn = false;

  void setTemperature(double value) {
    targetTemperature = value;
    print('Установлена температура: $targetTemperature°C');
  }

  void regulateTemperature() {
    if (temperature < targetTemperature) {
      heaterOn = true;
      print('Отопление включено.');
    } else {
      heaterOn = false;
      print('Отопление выключено.');
    }
  }

  void showState() {
    print('Текущая температура: $temperature°C');
    print('Желаемая температура: $targetTemperature°C');
    print('Отопление: ${heaterOn ? "Включено" : "Выключено"}');
  }

  showState();
  setTemperature(26);
  regulateTemperature();
  showState();
}