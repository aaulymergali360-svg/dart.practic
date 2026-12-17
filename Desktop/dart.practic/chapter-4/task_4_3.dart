
class Book {
  String title;
  String author;
  int year;
  bool isAvailable;

  Book({
    required this.title,
    required this.author,
    required this.year,
    this.isAvailable = true,
  });

  void showInfo() {
    print('Название: $title');
    print('Автор: $author');
    print('Год издания: $year');
    print('Доступна: ${isAvailable ? "Да" : "Нет"}');
    print('-------------------------');
  }
}

void main() {
  Book book1 = Book(
    title: 'Мастер и Маргарита',
    author: 'Михаил Булгаков',
    year: 1967,
    isAvailable: true,
  );

  Book book2 = Book(
    title: 'Преступление и наказание',
    author: 'Фёдор Достоевский',
    year: 1866,
  );

  Book book3 = Book(
    year: 1925,
    isAvailable: false,
    author: 'Михаил Булгаков',
    title: 'Собачье сердце',
  );

  book1.showInfo();
  book2.showInfo();
  book3.showInfo();
}