import 'package:lab/lab.dart' as lab;
import 'package:lab/transation_repository.dart';

void main(List<String> arguments) {
  final transationRepository = TransationRepository();

  transationRepository.add(
    lab.Transaction(id: '1', amount: 100, description: 'Groceries'),
  );

  for (var trans in transationRepository.transactions) {
    print('Transation list: ${trans}');
  }
}
