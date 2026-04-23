//1.
class Mug {
  Mug();
  void drink() {}
}

class Person {
  Person();
  void drinkFrom(Mug mug) => mug.drink();
}

//2.
abstract class Storage {
  void put(String item);
  bool take(String item);
}

class Shelf implements Storage {
  final List<String> _items = [];
  @override void put(String item) => _items.add(item);
  @override bool take(String item) => _items.remove(item);
}

class Wardrobe {
  final List<Shelf> _shelves = [];
  void add(Shelf shelf) => _shelves.add(shelf);
  void put(int nomer, String item) => _shelves[nomer].put(item);
  bool take(int nomer, String item) => _shelves[nomer].take(item);
}

//3.
abstract class Equipment {
  final double maxVes;
  Equipment(this.maxVes);
}

class Plate {
  final double ves;
  Plate(this.ves);
}

class Barbell extends Equipment {
  final List<Plate> levo = [], pravo = [];
  Barbell(super.maxVes);
  void addLeft(Plate p) => levo.add(p);
  void addRight(Plate p) => pravo.add(p);
}

//4.
class CurrencyConverter {
  static const Map<String, double> _rates = {'USD': 1.0, 'EUR': 0.93};
  static double convert(double summa, String from, String to) =>
      summa / _rates[from]! * _rates[to]!;
}

//5.
class Garage<T> {
  final List<T> _items = [];
  void add(T item) => _items.add(item);
  void remove(T item) => _items.remove(item);
}

//6.
class Vector {
  double x, y;
  Vector(this.x, this.y);
  Vector operator +(Vector o) => Vector(x + o.x, y + o.y);
  Vector operator -(Vector o) => Vector(x - o.x, y - o.y);
  Vector operator *(double s) => Vector(x * s, y * s);
  Vector operator /(double s) => Vector(x / s, y / s);
  @override
  String toString() => '($x, $y)';
}

//7.
enum CarState { stop, drive, turn }

abstract class Vehicle {
  void move();
}

class Car extends Vehicle {
  CarState sostoyanie = CarState.stop;
  @override void move() => sostoyanie = CarState.drive;
  void stop() => sostoyanie = CarState.stop;
  void turn(String storona) => sostoyanie = CarState.turn;
}

void main() {
  print('1.');
  Person().drinkFrom(Mug());
  print('Человек пьёт из кружки\n');

  print('2.');
  var shkaf = Wardrobe();
  shkaf.add(Shelf());
  shkaf.put(0, 'Vesh');
  print('Положили вещь в шкаф');
  shkaf.take(0, 'Vesh');
  print('Взяли вещь из шкафа\n');

  print('3.');
  var grif = Barbell(100);
  grif.addLeft(Plate(20));
  print('Добавили блин 20кг слева');
  grif.addRight(Plate(25));
  print('Добавили блин 25кг справа\n');

  print('4.');
  var result = CurrencyConverter.convert(100, 'USD', 'EUR');
  print('100 USD = ${result.toStringAsFixed(2)} EUR\n');

  print('5.');
  var garazh = Garage<String>();
  garazh.add('Avtomobil');
  print('Добавили автомобиль в гараж');
  garazh.remove('Avtomobil');
  print('Убрали автомобиль из гаража\n');

  print('6.');
  var v1 = Vector(2, 3);
  var v2 = Vector(4, 1);
  print('v1 = $v1');
  print('v2 = $v2');
  print('v1 + v2 = ${v1 + v2}');
  print('v1 - v2 = ${v1 - v2}');
  print('v1 * 2 = ${v1 * 2}');
  print('v2 / 2 = ${v2 / 2}\n');

  print('7.');
  var auto = Car();
  print('Начальное состояние: ${auto.sostoyanie}');
  auto.move();
  print('Состояние после move(): ${auto.sostoyanie}');
  auto.turn('vlevo');
  print('Состояние после turn(): ${auto.sostoyanie}');
  auto.stop();
  print('Состояние после stop(): ${auto.sostoyanie}');
}