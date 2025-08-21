void main() {
  var list = <int>[];
  var objectList = [1, 2.0, "3"];

  var constList = const [1, 2, 3];
  var constList2 = List.unmodifiable([1, 2, 3]);

  var filledList = List<int>.filled(5, 0, growable: true);
  filledList.add(1);

  var conditionList = [
    1,
    2,
    3,
    if (false) 4,
  ];

  List<int> intList1 = [1, 2, 3];
  List<String> stringList1 = [for (var i in intList1) '#$i'];
  print('stringList1 $stringList1');


  var list1 = <int?>[10, null, 20, null];
  var list2 = [for (var number in list1) ?number]; // or if (number != null)

  int? number1;
  int number2 = 1;
  var list3 = [?number1, number2];
}