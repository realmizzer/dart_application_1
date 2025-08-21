void main() {
  // var dictionary = Map<String, String>{}
  var dictionary = <String, String>{
    'にほん': 'Japan',
    'ごはん': 'Rice'
  };
  print(dictionary);

  var keys = [1, 2, 3];
  var values = ['one', 'two', 'three'];
  var myMap1 = Map<int, String>.fromIterables(keys, values);
  print(myMap1);



  Map<String, dynamic> caseMap = {
    "person1": {
      "name": "Tom",
      "age": 23,
    }
  };

  if (caseMap case {"person1": {"name": String empName}}) {
    print(empName);
  }
}