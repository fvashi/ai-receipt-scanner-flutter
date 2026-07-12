import 'package:injectable/injectable.dart';
import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@injectable
class GetExpenses {
  const GetExpenses(this._repository);
  final ExpenseRepository _repository;

  Future<List<Expense>> call() => _repository.getAll();
}
