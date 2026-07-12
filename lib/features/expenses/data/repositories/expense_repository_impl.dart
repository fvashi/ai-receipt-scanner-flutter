import 'package:isar/isar.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/notifiers/expense_data_notifier.dart';
import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../models/expense_model.dart';

@LazySingleton(as: ExpenseRepository)
class ExpenseRepositoryImpl implements ExpenseRepository {
  ExpenseRepositoryImpl(this._isar, this._dataNotifier);

  final Isar _isar;
  final ExpenseDataNotifier _dataNotifier;

  @override
  Future<List<Expense>> getAll() async {
    final models = await _isar.expenseModels.where().sortByDateDesc().findAll();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> save(Expense expense) async {
    final model = ExpenseModel.fromEntity(expense);
    await _isar.writeTxn(() => _isar.expenseModels.put(model));
    _dataNotifier.notifyChanged();
  }

  @override
  Future<void> delete(int id) async {
    await _isar.writeTxn(() => _isar.expenseModels.delete(id));
    _dataNotifier.notifyChanged();
  }
}
