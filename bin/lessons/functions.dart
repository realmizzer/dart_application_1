void functionWithNamedParams({
  required String name,
  int? age,
}) {
  print(name);
}

void functionWithDefaults(
  String name, [
    int? age = 18,
  ]
) {}

void main() {
  functionWithNamedParams(name: 'Max');
}