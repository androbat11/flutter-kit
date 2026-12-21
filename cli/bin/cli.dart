import 'package:command_runner/command_runner.dart';

const version = '0.0.1';

// Continue on: https://dart.dev/learn/tutorial/error-handling
void main(List<String> arguments) async {
  // Create an instance of your new CommandRunner and await its execution
  var commandRunner = CommandRunner()
    ..addCommand(HelpCommand());
  await commandRunner.run(arguments);
}
