void main() {
  // dynamic is static! type
  dynamic num1 = 1;
  num1 = null;
  num1 = '1';
  print(num1);

  Object num2 = 2;
  if (num2 is int) {
    print(num2.bitLength);
  }

  // num1.run() // no error, but will throw exception in runtime
  // num2.run() // error on the complile stage
}