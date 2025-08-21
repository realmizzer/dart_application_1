class Cat {
  final String name;
  final int age;

  Cat(this.name, this.age);
}

void main() {
  Map<int, String> map1 = {
    1: 'first',
    2: 'second',
  };
  for (var MapEntry(:key, :value) in map1.entries) {}

  List<Cat> catList = [
    Cat('Tom', 20),
    Cat('Snowy', 10),
  ];
  for (var Cat(:name, :age) in catList) {}
}