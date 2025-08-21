import 'dart:io' show stdin;

void main(List<String> arguments) {
  int number = 1;
  int million = 5_000__000;
  int hex = 0xDEAFF; // 912127

  var integer = 1;

  double c = 30.5;
  var d = 1.1;
  var exp = 1.42e5;


  int a = 1;
  // a = 3.5; err

  double b = 3.5;
  b = 3.toDouble();

  // general number
  num intAndDouble = 5;
  intAndDouble = 3.5;


  // module
  print(-5.abs()); // -5
  print((-5).abs()); // 5

  print(5.5.round()); // 6
  print(5.4.round()); // 5

  print(5.5.ceil()); // 6
  print(5.4.floor()); // 5



  print(5.isEven); // false
  print(6.isEven); // true

  print(5.isOdd); // true
  print(6.isOdd); // false

  print((-5).isNegative); // true
  print(6.isNegative); // false



  print(15.toRadixString(2)); // 1111
  print(15.toRadixString(8)); // 17
  print(15.toRadixString(16)); // f

  print(5.bitLength); // 3
  print(22.bitLength); // 5

  // max divider
  print(30.gcd(12)); // 6
  print(4.gcd(2)); // 2



  // ! - guarantee not null
  var readFirst = int.parse(stdin.readLineSync()!);
  var readSecond = int.parse(stdin.readLineSync()!);

  int num1 = 10;
  int num2 = 4;
  print(num1 / num2); // returns double
  print(num1 ~/ num2); // returns int
}