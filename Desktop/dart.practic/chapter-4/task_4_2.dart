
void main() {
  RobotWithoutConstructor robot1 = RobotWithoutConstructor();

  print('Робот без конструктора: ${robot1.name}');

  RobotWithConstructor robot2 = RobotWithConstructor('R2');

  print('Робот с конструктором: ${robot2.name}');
}

class RobotWithoutConstructor {
  String name = 'Без имени';
}

class RobotWithConstructor {
  String name;

  RobotWithConstructor(this.name);
}
