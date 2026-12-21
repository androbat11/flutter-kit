import 'package:command_runner/command_runner.dart';

const version = '0.0.1';

// Continue on: https://dart.dev/learn/tutorial/error-handling
void main(List<String> arguments) async {
  // Create an instance of your new CommandRunner and await its execution
  // onError method
  var commandRunner = CommandRunner(
    // Passes on error callback to the commandRunner
    
    onError: (Object error){
      if (error is Error){
        throw error;
      }
      if (error is Exception){
        print(error);
      }
    },
  )..addCommand(HelpCommand());
  commandRunner.run(arguments);
    
}
