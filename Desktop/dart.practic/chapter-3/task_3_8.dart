
class TemperatureSensor {
  List<double> measurements;
  int currentIndex = 0;

  TemperatureSensor(this.measurements);

  double? nextMeasurement() {
    if (currentIndex >= measurements.length) {
      return null;
    }

    double temperature = measurements[currentIndex];
    currentIndex++;

    return temperature;
  }
}

class Heater {
  bool isOn = false;

  void update(double temperature) {
    if (temperature < 20) {
      isOn = true;
    } else if (temperature > 23) {
      isOn = false;
    }
  }

  String getStatus() {
    return isOn ? 'Включён':'Выключен';
  }
}

void main() {
  TemperatureSensor sensor = TemperatureSensor([
    13.0,
    17.5,
   - 28.9,
    22.5,
    26.2,
    -24.8,
    48.0,
    -3.0,
    41.7,
    -20.4,
  ]);

  Heater heater = Heater();

  print('Температура---Обошреватель');
  for (int i = 0; i < 10; i++) {
    double? temperature = sensor.nextMeasurement();

    if (temperature == null) {
      break;
    }
    heater.update(temperature);

    print(
      '${temperature.toStringAsFixed(1)} °C       | ${heater.getStatus()}',
    );
  }
}
