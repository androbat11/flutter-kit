/// FormatException: it's a built-in Dart class
/// that implements Exception.
/// 
/// ArgumentException is designed as an exception rather than an Error. 
/// It includes additional properties to store the command and argument name associated with the error. This provides more context when handling the exception.
class ArgumentException extends FormatException {
  /// The command that was parsed before discovering the error
  ///
  /// This will be the empty if the error was on the root parser
  final String? command;

  final String? argumentName;

  ArgumentException(
    super.message, [
    this.command,
    this.argumentName,
    super.source,
    super.offset,
  ]);

  @override
  String toString() {
    return 'ArgumentException: $message';
  }
}
