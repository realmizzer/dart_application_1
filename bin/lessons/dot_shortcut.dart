enum IAmEnum {
  SomeItem,
}

class IAmClass {
  void foo() {}
}

void printSmth(IAmClass someClass) {
  print('printSmth');
}

void main() {
  // dart >3.9.0
  // IAmEnum someEnum = .SomeItem;
  // IAmClass someClass = .foo();
  // printSmth(.foo())
}