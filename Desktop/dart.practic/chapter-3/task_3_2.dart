
class Counter {
  int value = 0;
  void increment() {
    value++;
  }
  void reset() {
    value = 0;
  }
  void show() {
    print('Значение счётчика: $value');
  }
}

void main() {
  Counter counter = Counter();
  counter.increment();
  counter.increment();
  counter.increment();
  counter.show();
  counter.reset();
  counter.show();
}
