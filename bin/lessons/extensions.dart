import 'dart:math' as math;

extension MyInt on int {
  int pow(int val) {
    return math.pow(this, val).toInt();
  }
}

extension MyList on List<int> {}

// it also can extends from class, that already has operator implementations
extension type EmployeeID(int id) {
  bool operator >(EmployeeID val) {
    return id > val.id;
  }
}

class Employee {
  final EmployeeID id;

  Employee(this.id);
}

void main() {
  var number = 1;
  print(number.pow(3));

  var employee = Employee(EmployeeID(1)); // now, we cant add any number to id
}