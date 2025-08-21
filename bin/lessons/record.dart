void main() {
  var record1 = (1, 'ツ');
  var (num, smile) = record1;
  print(record1.runtimeType);
  print(record1.$1);
  print(record1.$2);

  var record2 = (name: 'Max', surname: '?');
  print('${record2.name} ${record2.surname}');

  // compare by key-value, not refrerences
  var compareRecord1 = (1, 'ツ');
  var compareRecord2 = (1, 'ツ');
  var compareRecord3 = (num: 1, smile: 'ツ');
  print(compareRecord1 == compareRecord2); // true
  print(compareRecord1 == compareRecord3); // false
}