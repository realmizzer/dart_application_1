import 'dart:async';

Future<int> downloadBytes() {
  var completer = Completer<int>();
  try {
    int x = 2;
    int y = 3;
    int result = x + y;
    completer.complete(result);
  } catch (err) {
    print(err);
    completer.completeError(err);
  }
  return completer.future;
}

void main() async {
  await downloadBytes();
}