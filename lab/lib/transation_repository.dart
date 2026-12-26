import 'package:lab/lab.dart';

class TransationRepository {
  final List<Transaction> _transations = List.empty(growable: true);

  List<Transaction> get transactions => 
    List.unmodifiable(_transations);

  void add(Transaction transaction) {
    _transations.add(transaction);
  }
}
