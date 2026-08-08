// Day 2 — Dart OOP: classes, constructors, inheritance

class Vehicle {
  final String make;
  final String model;
  final int wheels;

  // Standard constructor with initializer list.
  Vehicle(this.make, this.model, this.wheels);

  // Named constructor: an alternate way to build the same class.
  Vehicle.motorcycle(String make, String model) : this(make, model, 2);

  String describe() => '$make $model ($wheels wheels)';
}

// Inheritance: Car extends Vehicle and reuses its constructor via super.
class Car extends Vehicle {
  final int doors;

  Car(String make, String model, this.doors) : super(make, model, 4);

  @override
  String describe() => '${super.describe()}, $doors doors';
}

void main() {
  final bike = Vehicle.motorcycle('Royal Enfield', 'Classic 350');
  final car = Car('Toyota', 'Corolla', 4);

  final garage = <Vehicle>[bike, car];
  for (final vehicle in garage) {
    print(vehicle.describe());
  }
}
