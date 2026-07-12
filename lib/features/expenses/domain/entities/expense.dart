import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  const Expense({
    required this.id,
    required this.merchant,
    required this.amount,
    required this.date,
    required this.category,
    this.imagePath,
    this.notes,
  });

  final int id;
  final String merchant;
  final double amount;
  final DateTime date;
  final String category;
  final String? imagePath;
  final String? notes;

  @override
  List<Object?> get props => [id, merchant, amount, date, category];
}
