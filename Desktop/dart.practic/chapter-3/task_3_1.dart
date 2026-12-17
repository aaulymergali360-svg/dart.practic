
class Robot {
  String name = '';
  int batteryLevel = 0;

  void introduce() {
    print('А робот может сочинить симфонию $name. Заряд батареи: $batteryLevel%');
  }
}

void main() {
  Robot robot1 = Robot();
  robot1.name = 'А ### может мне тут рэп не исполнять';
  robot1.batteryLevel = 67000;

  Robot robot2 = Robot();
  robot2.name = 'Слышь тумба юмба ';
  robot2.batteryLevel = 52000;
  robot1.introduce();
  robot2.introduce();
}
