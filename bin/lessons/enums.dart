enum Country {
  Russia(firstVal: 1, secondVal: 2),
  USA(firstVal: 1, secondVal: 2);

  const Country ({
    required this.firstVal,
    required this.secondVal,
  });

  bool get isRussian => this.name == 'Russia';

  final int firstVal;
  final int secondVal;

  @override
  String toString() {
    return '${this.name} ${this.firstVal}';
  }
}

void main() {
  var russia = Country.Russia;
  print(russia);
}