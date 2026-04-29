//1 КЛАСС
class Mug {
  String volume = "Полная";
}

class Person {
  String name;
  Person(this.name);

  void drink(Mug mug) {
    if (mug.volume == "Полная") {
      print('$name пьет из кружки. Вкусно!');
      mug.volume = "Пустая";
    } else {
      print('Эй, кружка уже пустая!');
    }
  }
}

//2 КЛАСС
class Wardrobe {
  List<String> items = [];

  void putItem(String item) {
    items.add(item);
    print('Положили $item в шкаф.');
  }

  void takeItem(String item) {
    if (items.contains(item)) {
      items.remove(item);
      print('Забрали $item из шкафа.');
    } else {
      print('В шкафу нет такой вещи как $item.');
    }
  }
}

// 3 КЛАСС
class WeightPlate {
  double weight;
  WeightPlate(this.weight);
}

class Barbell {
  double maxWeight;
  List<WeightPlate> leftSide = [];
  List<WeightPlate> rightSide = [];

  Barbell(this.maxWeight);

  double getTotalWeight() {
    double total = 20.0; // допустим сам гриф весит 20 кг
    for (var plate in leftSide) {
      total += plate.weight;
    }
    for (var plate in rightSide) {
      total += plate.weight;
    }
    return total;
  }

  void addPlate(WeightPlate plate, String side) {
    if (getTotalWeight() + plate.weight > maxWeight) {
      print('Осторожно! Слишком тяжело, гриф сломается.');
      return;
    }

    if (side == "left") {
      leftSide.add(plate);
      print('Повесили блин ${plate.weight} кг слева.');
    } else if (side == "right") {
      rightSide.add(plate);
      print('Повесили блин ${plate.weight} кг справа.');
    }
  }
}

// 4 КЛАСС
class CurrencyConverter {
  double rubToUsd(double rub) {
    return rub / 90.0; // ну типа примерный курс
  }

  double usdToRub(double usd) {
    return usd * 90.0;
  }
}

// 5. КЛАСС
class Garage<T> {
  List<T> things = [];

  void putInGarage(T thing) {
    things.add(thing);
    print('Поставили объект в гараж.');
  }
}

// 6. КЛАСС
class MyNumber {
  int value;
  MyNumber(this.value);

  MyNumber operator +(MyNumber other) {
    return MyNumber(this.value + other.value);
  }

  MyNumber operator -(MyNumber other) {
    return MyNumber(this.value - other.value);
  }

  MyNumber operator *(MyNumber other) {
    return MyNumber(this.value * other.value);
  }

  MyNumber operator /(MyNumber other) {
    return MyNumber(
      this.value ~/ other.value,
    ); // целочисленное деление чтобы было проще
  }
}

// 7 КЛАСС
enum CarState { stop, drive, turn }

class Car {
  CarState state = CarState.stop;

  void changeState(CarState newState) {
    state = newState;
    print('Машина поменяла состояние на: $state');
  }
}

// 8 КЛАСС
abstract class Shape {
  double getArea();
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(this.width, this.height);

  @override
  double getArea() {
    return width * height;
  }
}

class Triangle extends Shape {
  double baseLen, height;
  Triangle(this.baseLen, this.height);

  @override
  double getArea() {
    return 0.5 * baseLen * height;
  }
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double getArea() {
    return 3.14 * radius * radius;
  }
}

// 9 КЛАСС
class NumberConverter {
  String decToHex(int num) {
    return num.toRadixString(16);
  }

  String decToOctal(int num) {
    return num.toRadixString(8);
  }

  int hexToDec(String hex) {
    return int.parse(hex, radix: 16);
  }
}

// 10 КЛАСС
class ShapeManager {
  List<Shape> shapes = [];

  void addShape(Shape shape) {
    shapes.add(shape);
  }

  Shape? getBiggestShape() {
    if (shapes.isEmpty) return null;

    Shape biggest = shapes[0];
    for (var shape in shapes) {
      if (shape.getArea() > biggest.getArea()) {
        biggest = shape;
      }
    }
    return biggest;
  }
}

// 11 КЛАСС
abstract class Cutlery {
  String name;
  Cutlery(this.name);
}

class Fork extends Cutlery {
  Fork() : super("Вилка");
}

class Spoon extends Cutlery {
  Spoon() : super("Ложка");
}

class Table {
  List<Cutlery> itemsOnTable = [];

  void putOnTable(Cutlery item) {
    itemsOnTable.add(item);
    print('Положили на стол: ${item.name}');
  }

  void takeFromTable(Cutlery item) {
    if (itemsOnTable.contains(item)) {
      itemsOnTable.remove(item);
      print('Убрали со стола: ${item.name}');
    } else {
      print('${item.name} сейчас нет на столе.');
    }
  }
}

//проверка
void main() {
  var mug = Mug();
  var vasya = Person("Вася");
  vasya.drink(mug);
  vasya.drink(mug);

  var shkaf = Wardrobe();
  shkaf.putItem("Шапка");
  shkaf.putItem("Куртка");
  shkaf.takeItem("Шапка");
  shkaf.takeItem("Носки");

  var grif = Barbell(100.0); // максимум 100 кг
  grif.addPlate(WeightPlate(20.0), "left");
  grif.addPlate(WeightPlate(20.0), "right");
  grif.addPlate(WeightPlate(50.0), "left"); // Тут должен сработать лимит

  var conv = CurrencyConverter();
  print('1000 рублей это примерно ${conv.rubToUsd(1000)} долларов');

  var myGarage = Garage<String>();
  myGarage.putInGarage("BMW");
  var intGarage = Garage<int>();
  intGarage.putInGarage(12345);

  var n1 = MyNumber(10);
  var n2 = MyNumber(3);
  var n3 = n1 + n2;
  print('Сумма (10+3): ${n3.value}');

  var car = Car();
  car.changeState(CarState.drive);
  car.changeState(CarState.stop);

  var rect = Rectangle(5, 4);
  print('Площадь прямоугольника 5x4 = ${rect.getArea()}');

  var numConv = NumberConverter();
  print('255 в 16-ричной: ${numConv.decToHex(255)}');
  print('255 в 8-ричной: ${numConv.decToOctal(255)}');

  var sm = ShapeManager();
  sm.addShape(Rectangle(2, 2));
  sm.addShape(Circle(5));
  sm.addShape(Triangle(10, 10));
  var biggest = sm.getBiggestShape();
  print('Максимальная площадь среди всех фигур: ${biggest?.getArea()}');

  var table = Table();
  var fork = Fork();
  table.putOnTable(fork);
  table.takeFromTable(fork);
}
