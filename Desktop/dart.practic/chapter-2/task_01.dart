class Robot {
  String name = '';
  int batteryLevel = 0;
}
void main() {
  Robot robot = Robot();

  robot.name = 'R2';
  robot.batteryLevel = 100;

  robot.batteryLevel -= 15;

  print('Робот ${robot.name}: заряд ${robot.batteryLevel}%');
}
