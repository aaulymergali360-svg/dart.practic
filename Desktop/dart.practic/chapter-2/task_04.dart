
class Book {
  String title = '';
  String author = '';
  int year = 0;
  bool isAvailable = false;
}

void main() {
  List<Book> books = [];

  Book book1 = Book();
  book1.title = 'Преступление и наказание';
  book1.author = 'Федор Достоевский';
  book1.year = 1867;
  book1.isAvailable = true;

  Book book2 = Book();
  book2.title = 'Вий';
  book2.author = 'Николай Гоголь';
  book2.year = 1994;
  book2.isAvailable = false;

  Book book3 = Book();
  book3.title = 'Исповедь Неполноценного человека';
  book3.author = 'Дазай Осаму';
  book3.year = 1948;
  book3.isAvailable = true;

  Book book4 = Book();
  book4.title = 'Идиот';
  book4.author = 'Фёдор Достоевский';
  book4.year = 1869;
  book4.isAvailable = false;

  Book book5 = Book();
  book5.title = 'Мастер и Маргарита';
  book5.author = 'Михаил Булгаков';
  book5.year = 1967;
  book5.isAvailable = true;

  books.addAll([book1, book2, book3, book4, book5]);

  int availableCount = 0;

  print('Доступные книги:');

  for (Book book in books) {
    if (book.isAvailable) {
      print('${book.title} — ${book.author}, ${book.year}');
      availableCount++;
    }
  }
  print('количество доступных книг: $availableCount');
}
