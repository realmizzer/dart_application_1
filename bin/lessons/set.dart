void main() {
  Set<int> mySet = <int>{1, 2, 2, 3};
  print(mySet);

  var constSet = Set.unmodifiable({1, 2, 3});
  var constSet2 = const <int>{1, 2, 3};

  var list1 = <int>[1, 2, 2, 3];
  var list2 = Set.from(list1).toList();
}