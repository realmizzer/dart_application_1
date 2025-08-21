mixin MathOperations {
  int sum(int x, int y) {
    return x + y;
  }
  int calculate([int? x, int? y]);
  void log() {
    print('MathOperations log');
  }
}

mixin IO {
  void log() {
    print('IO log');
  }
}

class Calculator with MathOperations, IO {
  @override
  int calculate([int? x, int? y]) {
    // TODO: implement calculate
    throw UnimplementedError();
  }

}

void main() {
  var calc = Calculator();
  calc.log(); // IO log, because that mixin goes last
  print(calc.sum(2, 2));
}