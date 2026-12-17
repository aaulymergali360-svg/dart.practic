
class Student {
  final int id;
  final String name;
  int course;
  String group;
  Student(this.id, this.name, this.course, this.group);
 
  void moveToNextCourse() {
    course++;
  }

  void showInfo() {
    print('ID: $id');
    print('Имя: $name');
    print('Курс: $course');
    print('Группа: $group');
    print('----------------------');
  }
}

void main() {
  Student student = Student(1, 'Александр', 2, 'ИС-21');

  print('Информация до изменений:');
  student.showInfo();
  student.course = 3;
  student.group = 'ИС-31';

  print('После изменения курса и группы:');
  student.showInfo();

  student.moveToNextCourse();

  print('После перехода на следующий курс:');
  student.showInfo();
