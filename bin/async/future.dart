// it looks like promises in js
void main() {
  // end main -> 7 -> second
  var future = Future<int>(() => 2 + 5);
  Future(() => 'second');
  future
    .timeout(
      Duration(seconds: 3),
      onTimeout: () => 0
    )
    .then((int value) {
      print(value);
    });

  var futureValue = Future<String>.value('Hello, Futures');
  var delayedFuture = Future<void>.delayed(Duration(seconds: 3), () => print('i was delayed'));
  var waitFuture = Future.wait([Future.value('')]); // Promise.all([])
  Future.any([Future.value(1)]).then((value) => print(value));    
  
  print('end main');
}