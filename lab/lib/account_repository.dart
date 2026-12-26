import 'package:lab/lab.dart';

class AccountRepository {
  final List<Account> _account = List.empty(growable: true);

  List<Account> get account => List.unmodifiable(_account);

  void addAccount(Account account) {
    _account.add(account);
  }
}
