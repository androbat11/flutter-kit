enum OptionType { flag, option }

class Option {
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
  final String name;
  final OptionType type;
  final String? help;
  final String? abbr;
  final Object? defaultValue;
  final String? valueHelp;

  /* getter function */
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
class ArgResult {
  String? commnad;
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
    for (var option in options.keys.where(
      (option) => option.type == OptionType.flag,
    )) {
      if (option.name == name) {
        return options[option] as bool;
      }
    }
    return false;
  }

  bool hasOption(String name) {
    return options.keys.any((option) => option.name == name);
  }

  ({Option option, Object? input}) getOption(String name) {
    var mapEntry = options.entries.firstWhere(
      (entry) => entry.key.name == name || entry.key.abbr == name,
    );

    return (option: mapEntry.key, input: mapEntry.value);
  }
}
