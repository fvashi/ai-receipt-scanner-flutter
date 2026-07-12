import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:receipt_ai/features/expenses/data/models/expense_model.dart';
import 'package:receipt_ai/features/expenses/domain/entities/expense.dart';

void main() {
  group('ExpenseModel', () {
    test('fromEntity/toEntity round-trips an already-saved expense', () {
      final expense = Expense(
        id: 42,
        merchant: 'Starbucks',
        amount: 12.5,
        date: DateTime(2026, 1, 15),
        category: 'Food',
        imagePath: '/tmp/receipt.jpg',
        notes: 'Latte',
      );

      final model = ExpenseModel.fromEntity(expense);
      final roundTripped = model.toEntity();

      expect(model.id, 42);
      expect(roundTripped, expense);
    });

    test('fromEntity assigns Isar.autoIncrement for a new (id == 0) expense', () {
      final expense = Expense(
        id: 0,
        merchant: 'New Merchant',
        amount: 10,
        date: DateTime(2026, 1, 1),
        category: 'Other',
      );

      final model = ExpenseModel.fromEntity(expense);

      expect(model.id, Isar.autoIncrement);
    });
  });
}
