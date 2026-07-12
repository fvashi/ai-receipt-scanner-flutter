import 'package:injectable/injectable.dart';
import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@injectable
class SaveExpense {
  const SaveExpense(this._repository);
  final ExpenseRepository _repository;

  Future<void> call(Expense expense) => _repository.save(expense);
}
