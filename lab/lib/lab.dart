class UserV1 {
  String name = "Manuel";
}

class User {
  /* _name is private, we make it private by adding _ in front. */
  String _name = "Michael Jackson";

  /// We make it available through the getter function.
  String get name => _name;
}

class Transaction {
  final String id;
  final double amount;
  final String description;

  Transaction({
    required this.id,
    required this.amount,
    required this.description,
  });
}

class Account {
  final name;
  final lastName;
  final age;

  Account({required this.name, required this.lastName, required this.age});
}
