// base - cant implements, only extends
// you can use class as interface, but a user should to implement every fields and methods
base class Animal {
  final String name;
  int? age;

  Animal(this.name, {int age = 0});
}

final class Dog extends Animal {
  Dog(
    super.name
  );

  Dog.ageWithDefaultName(int age) : super('Barsik', age: age);

  void bark() {
    print('Bark!');
  }
}

final class Cat extends Animal {
  Cat(
    super.name
  );

  void meow() {
    print('meow~');
  }
}