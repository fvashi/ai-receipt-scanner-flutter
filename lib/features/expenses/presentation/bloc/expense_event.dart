part of 'expense_bloc.dart';

sealed class ExpenseEvent extends Equatable {
  const ExpenseEvent();
  @override
  List<Object?> get props => [];
}

final class ExpenseLoadRequested extends ExpenseEvent {
  const ExpenseLoadRequested();
}

final class ExpensePreviousMonthRequested extends ExpenseEvent {
  const ExpensePreviousMonthRequested();
}

final class ExpenseNextMonthRequested extends ExpenseEvent {
  const ExpenseNextMonthRequested();
}

final class ExpenseSearchChanged extends ExpenseEvent {
  const ExpenseSearchChanged(this.query);
  final String query;
  @override
  List<Object?> get props => [query];
}

final class ExpenseDeleteRequested extends ExpenseEvent {
  const ExpenseDeleteRequested(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

final class ExpenseDeleteConfirmed extends ExpenseEvent {
  const ExpenseDeleteConfirmed(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

final class ExpenseUndoDeleteRequested extends ExpenseEvent {
  const ExpenseUndoDeleteRequested();
}

/// Internal — fired when [ExpenseDataNotifier] reports a save/delete
/// elsewhere, not a user action.
final class ExpenseExternalDataChanged extends ExpenseEvent {
  const ExpenseExternalDataChanged();
}
