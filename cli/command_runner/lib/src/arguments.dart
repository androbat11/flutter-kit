import 'dart:async';
import 'dart:collection';

import 'command_runner_base.dart';

enum OptionType { flag, option }

typedef GetOptionResponse = ({
  Option option,
  Object? input,
});

/*
 * In Dart, an abstract class is a class that cannot be instantiated directly (calling CliElement() causes a compile-time error). Instead, it serves as a blueprint or contract that other classes extend. 
 *     ┌──────────────┐
       │  CliElement  │ (abstract: blueprint for all CLI elements)
       └──────┬───────┘
              │
      ┌───────┴───────┐
      ▼               ▼
┌───────────┐   ┌───────────┐
│  Option   │   │  Command  │ (abstract: blueprint for commands)
└───────────┘   └─────┬─────┘
                      │
                      ▼
               ┌─────────────┐
               │ HelpCommand │ (can be instantiated and run)
               └─────────────┘

*/
abstract class CliElement {
  String get name;
  String? get help;

  /* 
  * In the case of flags, the default value is a bool.
  * In other options and commands, the default value is a String.
  * NB: flags are just Option objects that don't take areguments. 
  */
  Object? get defaultValue;
  String? get valueHelp;

  String get usage;
}

abstract class Command extends CliElement {
  @override
  String get name;

  String get description;
  bool get requiresArgument => false;

  // https://www.geeksforgeeks.org/dart/dart-late-keyword/
  late CommandRunner runner;

  @override
  String? help;

  @override
  String? defaultValue;

  @override
  String? valueHelp;

  /* 
   * Prefixing _options with an underscore (_) makes library-private,
   * preventing code outside arguments.dart from modifying the list directly.
   * (Only setters and getters)
  */
  final List<Option> _options = [];

  /* 
   * @UnmodifableSetView: Exposes a read-only view of the command's
   * options, ensuring callers cannot mutate internal state directly.
   */
  UnmodifiableSetView<Option> get options =>
      UnmodifiableSetView(_options.toSet());

  // addFlag and addOption provide controlled methods to create
  // and register valid Option instances into the command
  void addFlag(
    String name, {
    String? help,
    String? abbr,
    String? valueHelp,
  }) {
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: false,
        valueHelp: valueHelp,
        type: OptionType.flag,
      ),
    );
  }

  void addOption(
    String name, {
    String? help,
    String? abbr,
    String? defaultValue,
    String? valueHelp,
  }) {
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: defaultValue,
        valueHelp: valueHelp,
        type: OptionType.option,
      ),
    );
  }

  // FutureOr -> Allows the method to return either a raw sync value
  // or a Future for async operations.
  FutureOr<Object?> run(ArgResults args);

  // Formats the command's name and description for CLI
  @override
  String get usage {
    return "$name: $description";
  }
}

class Option extends CliElement {
  /* Option in this case represents the constructor of the class*/
  Option(
    this.name, {
    required this.type,
    this.help,
    this.abbr,
    this.defaultValue,
    this.valueHelp,
  });

  /* final make sure those are inmutable 
   * You cannot change it after creation.
  */
  @override
  final String name;

  final OptionType type;

  @override
  final String? help;

  final String? abbr;

  @override
  final Object? defaultValue;

  @override
  final String? valueHelp;

  /* getter function */
  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr, --$name: $help';
    }
    return '--$name: $help';
  }
}

/* ArgResult class stores the output of parsing
 * command-line input. It maps earch Option to its user-supplied
 * value.
*/
class ArgResults {
  Command? command;
  String? commandArg;
  Map<Option, Object?> options = {};

  // Returns true if the flag exist and is true
  /*
   * option map - Associates each Option instance with its parsed user input.
   * where() - filters keys to inspect only boolean flags
   * ignoring options that take string arguments.
   * Record return type: Returns a lightweight, named record grouping
   * both the Option and its value without declaring a separete class. 
  */
  bool flag(String name) {
    /* Filter all the flags options from the map.*/
    var filteredFlags = options.keys.where(
      (option) => option.type == OptionType.flag,
    );
    for (var option in filteredFlags) {
      if (option.name == name) {
        /* option.name == name will be true in this scope */
        /* otherwise, we just return false as default. */
        return options[option] = true;
      }
    }
    return false;
  }

  bool hasOption(String name) {
    return options.keys.any(
      (option) => option.name == name,
    );
  }

  GetOptionResponse getOption(String name) {
    var mapEntry = options.entries.firstWhere(
      (entry) =>
          entry.key.name == name || entry.key.abbr == name,
    );

    return (option: mapEntry.key, input: mapEntry.value);
  }
}
