class Employee {
  final String name;
  final int age;
  final int salary;

  Employee(this.name, this.age, this.salary);
}

void main() {
  // list case
  List<int> caseList = [1, 2, 3];
  if (caseList case [int x, int y]) {
    print("case $x $y");
  } else if (caseList case [int x, ..., int y]) {
    print("case else $x $y");
  }

  // class case
  var employee = Employee('Max', 22, 180_000);
  if (employee case Employee(:String name, :int age, :int salary)) {
    print("case $name $age $salary");
  }

  if (employee case Employee(:String name, :int age, :int salary) when salary > 100_000) {
    print("when-case is good");
  }

  switch (employee) {
    case Employee(name: 'Max', age: 22, salary: 180_000):
      print('full matching');
    case Employee(name: 'Max', age: int age):
      print('part matching');
    case Employee(name: String name, salary: >100_000):
      print('$name is rich');
  }

  // switch case
  var command = 'open';
  // prepare: like goto in .bat
  switch (command) {
    prepare:
    case 'prepare':
      print('prepare');
    case 'open':
      print('open');
      continue prepare;
    default: // or case _:
      print('end');
  }

  // switch expression
  var expNum = 10;
  var expNum2 = switch (expNum) {
    <10 || >0 => 5 + expNum,
    _ => 10 - expNum,
  };

  // another pattern matching
  var arrs = [
    [1],
    [1, 2],
    [1, 2, 3],
  ];

  for (var elem in arrs) {
    switch (elem) {
      case [1]: 
        print([elem.first]);
      case [1, ..., 3]:
        print('elem contains an arr with three or more elems');
      case [...]:
        print('any length');
    }
  }

  // properties switch-case
  List<String> propList = ['hello', 'darkness', 'my', 'old', 'friend'];

  for (var elem in propList) {
    switch (elem) {
      case String(length: > 10):
        print("a propList's elem has more than 10 letters");
    }
  }
}