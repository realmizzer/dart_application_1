import 'dart:async';

void main() {
  Future(() => print('future1'));

  // first elem of the microtask queue
  Future.microtask(() {
    print('future microtask');
  });
  // second elem of the microtask queue
  scheduleMicrotask(() {
    print('scheduleMicrotask');
  });
}