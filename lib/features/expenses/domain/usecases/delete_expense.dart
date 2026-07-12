import 'package:injectable/injectable.dart';
import '../repositories/expense_repository.dart';

@injectable
class DeleteExpense {
  const DeleteExpense(this._repository);
  final ExpenseRepository _repository;

  Future<void> call(int id) => _repository.delete(id);
}
