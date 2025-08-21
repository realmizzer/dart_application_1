class SingleCat {
  String _name;
  int age;
  // static SingleCat _singleCat = SingleCat.fromName('', 0);

  // SingleCat.fromName(this._name, this.age);

  // factory SingleCat(String name, int age) {
  //   _singleCat = SingleCat.fromName(name, age);
  //   return _singleCat;
  // }

  static SingleCat? _singleCat;

  // private constructor
  SingleCat._(this._name, this.age);

  factory SingleCat([String name='', int age=0]) {
    return _singleCat ??= SingleCat._(name, age);
  }
}

class ImmutableCat {
  final name;
  final age;

  // const ImmutableCat.onlyName(String name) : this (name: name);
  const ImmutableCat(this.name, this.age);
}

class Cat {
  late final String name;
  int age = 0;
  String _address = '';
  bool _isSleeping = false;

  Cat.onlyName(String name) : this(name: name, isSleeping: true);


  Cat({
    required this.name,
    required bool isSleeping,
    this.age = 2,
    String address = 'Unknown',
  }) : _isSleeping = isSleeping,
      _address = address;

  String get address => _address;
  set address(String val) => _address = val;

  void sleep() {
    if (_isSleeping) {
      print('$name is already sleeping');
    } else {
      _isSleeping = true;
      print('its a nap time...');
    }
  }

  void wakeUp() {
    if (_isSleeping) {
      _isSleeping = false;
      print('$name has woke up');
    }
  }

  void voice() {
    if (_isSleeping) return;
    print('meow!');
  }

  void getSleepState() {
    var message = _isSleeping ? "$name is sleeping" : "$name aint sleeping";
    print(message);
  }
}

void main() {
  // var cat = Cat()
  //           ..name = 'Tom';
  //           // .._isSleeping = false;

  var immutableCat = const ImmutableCat('Alex', 20);
  var cat = Cat.onlyName('Tom');
  cat.sleep();
  cat.voice();
  cat.getSleepState();
  cat.wakeUp();
  cat.getSleepState();
  cat.voice();
}