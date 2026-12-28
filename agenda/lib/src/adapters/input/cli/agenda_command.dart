import 'package:args/command_runner.dart';

abstract class AgendaCommand extends Command<void> {
  AgendaCommand() {
    requiredOptions.forEach(
      (name, help) => argParser.addOption(name, help: help),
    );
    print("Sample command...");
  }

  /// Option name -> help text. Each command overrides this with its own.
  Map<String, String> get requiredOptions => const {};

  /// Reads a required option, or stops with a usage error.
  String readRequired(String name) {
    final value = argResults!.option(name);
    if (value == null) usageException('Missing required option --$name');
    return value;
  }
}
