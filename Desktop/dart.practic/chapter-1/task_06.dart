void main() {
  Map<String, dynamic> book = {
    'title': 'Норвежский Лес',
    'author': 'Харуки Мураками',
    'year': 1987,
    'genre': 'Драма',
    'isAvailable': true,
  };

  void showBook() {
    print('Название: ${book['title']}');
    print('Автор: ${book['author']}');
    print('Год: ${book['year']}');
    print('Жанр: ${book['genre']}');
    print('Доступна: ${book['isAvailable']}');
  }
  showBook();
}