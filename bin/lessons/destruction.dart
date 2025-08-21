class Employee {
  final String name;
  final int age;
  final int salary;

  Employee(this.name, this.age, this.salary);
}

void main() {
  var list1 = [1, 2, 3, 4, 5, 6, 7];
  var [_, a, ...b, c] = list1;

  var list2 = [4, 5, 6];
  var [listA, listB] = [list2, list1];

  final map1 = {"first": 1, "second": 2};
  final {"first": firstVar} = map1;
  print(firstVar);

  final map2 = {"first": [1, 2, 3]};
  final {"first": [num1, _, num2]} = map2;

  var employee = Employee('Max', 22, 180_000);
  var Employee(name: empName, :age, :salary) = employee;
  print("$empName $age $salary");
}