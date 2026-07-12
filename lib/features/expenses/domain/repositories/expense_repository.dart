import '../entities/expense.dart';

abstract interface class ExpenseRepository {
  Future<List<Expense>> getAll();
  Future<void> save(Expense expense);
  Future<void> delete(int id);
}
