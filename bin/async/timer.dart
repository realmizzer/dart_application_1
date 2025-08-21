import 'dart:async';

void main() {
  Timer.periodic(Duration(milliseconds: 500), (timer) {
    var count = 0;
    if (++count == 10) {
      timer.cancel();
    }
  });
}