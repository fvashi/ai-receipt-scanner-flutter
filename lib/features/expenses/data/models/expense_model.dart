import 'package:isar/isar.dart';
import '../../domain/entities/expense.dart';

part 'expense_model.g.dart';

@collection
class ExpenseModel {
  Id id = Isar.autoIncrement;

  late String merchant;
  late double amount;

  @Index()
  late DateTime date;

  @Index()
  late String category;

  String? imagePath;
  String? notes;

  Expense toEntity() => Expense(
        id: id,
        merchant: merchant,
        amount: amount,
        date: date,
        category: category,
        imagePath: imagePath,
        notes: notes,
      );

  static ExpenseModel fromEntity(Expense expense) {
    return ExpenseModel()
      ..id = expense.id == 0 ? Isar.autoIncrement : expense.id
      ..merchant = expense.merchant
      ..amount = expense.amount
      ..date = expense.date
      ..category = expense.category
      ..imagePath = expense.imagePath
      ..notes = expense.notes;
  }
}
