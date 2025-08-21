import 'dart:async';

Iterable<int> generateNumber() sync* {
  var x = 0;
  while (x < 5) {
    yield x++;
  }
}

Stream<int> generateNumberAsync() async* {
  var x = 0;
  while (x < 5) {
    yield x++;
  }
}

void printAsyncFor() async {
  var list = <int>[1, 2, 3];
  var stream = Stream.fromIterable(list);
  print('start');
  await for (var elem in stream) {
    print(elem);
  }
  print('end');
}

void main() {
  // sync generator
  var list = <int>[];
  for (var x in generateNumber()) {
    list.add(x);
  }
  print(list);

  // async generator
  Stream<int> sequence = generateNumberAsync();
  sequence.listen(print, onError: (e) => print(e));

  // stream controller
  StreamController<String> controller = StreamController<String>();
  final subscription = controller.stream.listen((String data) => print(data));
  controller.add('Hi');
  controller.add('subscriptions');
}