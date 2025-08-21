class MyException implements Exception {
  final String message;
  MyException(this.message);
}

class MyError extends Error {}

void myFunc(int val) {
  // throw an exception, if condition is false
  // p.s. use only with primitive types
  assert(val != 0, 'Division by zero');
  print(10 / val);
}

void main() {
  myFunc(1);
  return;
  try {
    var result = 1 / 0;
    print(result);
    if (result > 0) {
      throw UnsupportedError('message');
    }
  } on IntegerDivisionByZeroException { 
    print("IntegerDivisionByZeroException");
  } on StackOverflowError catch (e) {
    print(e);
  } catch (e) {
    print("some error: $e");
    rethrow; // helps to throw an error to upstack functions
  } finally {
    print('finally');
  }
}