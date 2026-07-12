part of 'expense_bloc.dart';

sealed class ExpenseState extends Equatable {
  const ExpenseState();
  @override
  List<Object?> get props => [];
}

final class ExpenseInitial extends ExpenseState {
  const ExpenseInitial();
}

final class ExpenseLoading extends ExpenseState {
  const ExpenseLoading();
}

final class ExpenseLoaded extends ExpenseState {
  const ExpenseLoaded({
    required this.month,
    required this.expenses,
    required this.searchQuery,
    required this.totalAmount,
    required this.receiptCount,
    required this.topCategory,
    this.pendingDeleteId,
    this.recentlyDeleted,
    this.deleteErrorMessage,
  });

  final DateTime month;
  final List<Expense> expenses;
  final String searchQuery;
  final double totalAmount;
  final int receiptCount;
  final String? topCategory;
  final int? pendingDeleteId;
  final Expense? recentlyDeleted;

  /// One-shot signal: set when a confirmed delete failed and the optimistic
  /// removal was reverted. The page shows this once (via listenWhen) then it
  /// is cleared on the next state rebuild.
  final String? deleteErrorMessage;

  @override
  List<Object?> get props => [
        month,
        expenses,
        searchQuery,
        totalAmount,
        receiptCount,
        topCategory,
        pendingDeleteId,
        recentlyDeleted,
        deleteErrorMessage,
      ];
}

final class ExpenseError extends ExpenseState {
  const ExpenseError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
