import 'package:args/args.dart';
import 'package:dart_application_1/calculator.dart' as calc;

void main (List<String> arguments) {
  print(calc.multiply(5, 2));

  // a variable must be a constant or .exe will use a default value 
  const ENV_INT = int.fromEnvironment('ENV_INT');

  var parser = ArgParser();
  // -f=1
  parser.addOption(
    'first',
    abbr: 'f',
    help: 'First Number',
    defaultsTo: '0',
  );
  // -a
  parser.addFlag(
    'add',
    abbr: 'a',
    help: 'Add Mode',
    defaultsTo: true,
  );
}