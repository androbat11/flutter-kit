import 'dart:collection';
import 'dart:io';

import 'arguments.dart';

class CommandRunner {
  final Map<String, Command> _commands = <String, Command>{};

  UnmodifiableSetView<Command> get commands =>
      // ..._commands Unpacks the values of the private _commands map
      // into a new set, preventing callers from modifying the userlying map.
      UnmodifiableSetView<Command>({..._commands.values});

  Future<void> run(List<String> input) async {
    final ArgResults results = parse(input);
    if (results.command != null) {
      // command!.run -> ! assert the command is null, because
      // we previously checked if result.command != null
      Object? output = await results.command!.run(results);
      print(output.toString());
    }
  }

  void addCommand(Command command) {
    _commands[command.name] = command;
    command.runner = this;
  }

  ArgResults parse(List<String> input) {
    var results = ArgResults();
    results.command = input.isEmpty ? null : _commands[input.first];
    return results;
  }

  String get usage {
    final exeFile = Platform.script.path.split('/').last;
    return 'Usage: dart bin/$exeFile <command> [commandArg?] [...options?]';
  }
}
