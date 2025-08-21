class MyCalculator {
  int call(int a, int b) => a + b;
}

void main() {
  var sum = MyCalculator();
  print(sum(2, 3));
}