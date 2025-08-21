// scope
late String lateName;
// final int variable; // error

void main() {
  final int a;
  const int b = 5;
  // b = 3 // error
  a = 4;
  // a = 3 // error
  print("$a $b");

  lateName = 'Tom';
  print(lateName);
}