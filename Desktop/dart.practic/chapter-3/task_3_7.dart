
class Student {
  String name;
  List<int> marks = [];
  Student(this.name);
  void addMark(int mark) {
    if (mark >= 1 && mark <= 5) {
      marks.add(mark);
      print('Оценка $mark добавлена.');
    } else {
      print('Ошибка: оценка должна быть от 1 до 5.');
    }
  }
  double calculateAverage() {
    if (marks.isEmpty) {
      return 0;
    }

    int sum = marks.reduce((a, b) => a + b);
    return sum / marks.length;
  }

  int? findBestMark() {
    if (marks.isEmpty) {
      return null;
    }

    return marks.reduce((a, b) => a > b ? a : b);
  }

  bool hasDebt() {
    return marks.any((mark) => mark < 3);
  }

  void showInfo() {
    print('Студент: $name');
    print('Оценки: $marks');
    print('Средний балл: ${calculateAverage().toStringAsFixed(2)}');
    print('Лучшая оценка: ${findBestMark() ?? "Нет оценок"}');
    print('Есть задолженность: ${hasDebt() ? "Да" : "Нет"}');
  }
}

void main() {
  Student student = Student('Акерке');

  student.addMark(5);
  student.addMark(4);
  student.addMark(2);
  student.addMark(5);

  student.showInfo();

  print('Проверка пустого списка');

  Student newStudent = Student('Султан');
  newStudent.showInfo();
}
