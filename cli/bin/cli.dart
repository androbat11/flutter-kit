import 'package:cli/cli.dart' as cli;

void searchWikipedia(List<String>? arguments) {
  print("search received arguments $arguments");
}

void main(List<String> arguments) {
  print('Hello world: ${cli.calculate(6, 7)}!');
}
