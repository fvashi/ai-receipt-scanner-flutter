import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/notifiers/expense_data_notifier.dart';
import '../../domain/entities/expense.dart';
import '../../domain/usecases/delete_expense.dart';
import '../../domain/usecases/get_expenses.dart';

part 'expense_event.dart';
part 'expense_state.dart';

@injectable
class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc(this._getExpenses, this._deleteExpense, this._dataNotifier)
      : super(const ExpenseInitial()) {
    on<ExpenseLoadRequested>(_onLoadRequested);
    on<ExpensePreviousMonthRequested>(_onPreviousMonth);
    on<ExpenseNextMonthRequested>(_onNextMonth);
    on<ExpenseSearchChanged>(_onSearchChanged);
    on<ExpenseDeleteRequested>(_onDeleteRequested);
    on<ExpenseDeleteConfirmed>(_onDeleteConfirmed);
    on<ExpenseUndoDeleteRequested>(_onUndoRequested);
    on<ExpenseExternalDataChanged>(_onExternalDataChanged);
    _dataNotifier.addListener(_onExternalChange);
  }

  final GetExpenses _getExpenses;
  final DeleteExpense _deleteExpense;
  final ExpenseDataNotifier _dataNotifier;
  List<Expense> _allExpenses = [];

  void _onExternalChange() => add(const ExpenseExternalDataChanged());

  @override
  Future<void> close() {
    _dataNotifier.removeListener(_onExternalChange);
    return super.close();
  }

  /// Keeps this bloc's list in sync when an expense is saved/deleted
  /// elsewhere (e.g. from the Review page) while this page's bloc instance
  /// is still alive — `StatefulShellRoute.indexedStack` keeps tabs (and
  /// their blocs) around across tab switches, so without this a
  /// previously-built Expenses tab would keep showing stale data.
  /// Unlike [_onLoadRequested], this preserves the current month/search/
  /// pending-delete UI instead of resetting it.
  Future<void> _onExternalDataChanged(
    ExpenseExternalDataChanged event,
    Emitter<ExpenseState> emit,
  ) async {
    final current = state;
    if (current is! ExpenseLoaded) return;
    try {
      _allExpenses = await _getExpenses();
      emit(_buildState(
        current.month,
        current.searchQuery,
        pendingDeleteId: current.pendingDeleteId,
        recentlyDeleted: current.recentlyDeleted,
      ));
    } catch (_) {
      // Keep showing existing cached data rather than surfacing an error
      // for a background sync the user didn't explicitly request.
    }
  }

  Future<void> _onLoadRequested(
    ExpenseLoadRequested event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(const ExpenseLoading());
    try {
      _allExpenses = await _getExpenses();
      final now = DateTime.now();
      emit(_buildState(DateTime(now.year, now.month), ''));
    } catch (_) {
      emit(const ExpenseError('Could not load expenses. Please restart the app.'));
    }
  }

  void _onPreviousMonth(ExpensePreviousMonthRequested event, Emitter<ExpenseState> emit) {
    final current = state;
    if (current is! ExpenseLoaded) return;
    final previous = DateTime(current.month.year, current.month.month - 1);
    emit(_buildState(previous, current.searchQuery));
  }

  void _onNextMonth(ExpenseNextMonthRequested event, Emitter<ExpenseState> emit) {
    final current = state;
    if (current is! ExpenseLoaded) return;
    final next = DateTime(current.month.year, current.month.month + 1);
    emit(_buildState(next, current.searchQuery));
  }

  void _onSearchChanged(ExpenseSearchChanged event, Emitter<ExpenseState> emit) {
    final current = state;
    if (current is! ExpenseLoaded) return;
    emit(_buildState(current.month, event.query));
  }

  Future<void> _onDeleteRequested(
    ExpenseDeleteRequested event,
    Emitter<ExpenseState> emit,
  ) async {
    final current = state;
    if (current is! ExpenseLoaded) return;

    if (current.pendingDeleteId != null && current.pendingDeleteId != event.id) {
      await _finalizePendingDelete(current.pendingDeleteId!, current.recentlyDeleted);
    }

    final expense = _allExpenses.firstWhere((e) => e.id == event.id);
    _allExpenses = _allExpenses.where((e) => e.id != event.id).toList();

    emit(_buildState(
      current.month,
      current.searchQuery,
      pendingDeleteId: event.id,
      recentlyDeleted: expense,
    ));

    Future.delayed(const Duration(seconds: 5), () => add(ExpenseDeleteConfirmed(event.id)));
  }

  Future<void> _onDeleteConfirmed(
    ExpenseDeleteConfirmed event,
    Emitter<ExpenseState> emit,
  ) async {
    final current = state;
    if (current is! ExpenseLoaded || current.pendingDeleteId != event.id) return;

    try {
      await _deleteExpense(event.id);
      emit(_buildState(current.month, current.searchQuery));
    } catch (_) {
      final restored = current.recentlyDeleted;
      if (restored != null) _allExpenses = [..._allExpenses, restored];
      emit(_buildState(
        current.month,
        current.searchQuery,
        deleteErrorMessage: 'Could not delete. Please try again.',
      ));
    }
  }

  /// Commits a delete that was already superseded by a newer pending one.
  /// If Isar rejects it, the item is put back so it isn't silently lost.
  Future<void> _finalizePendingDelete(int id, Expense? recentlyDeleted) async {
    try {
      await _deleteExpense(id);
    } catch (_) {
      if (recentlyDeleted != null) _allExpenses = [..._allExpenses, recentlyDeleted];
    }
  }

  void _onUndoRequested(ExpenseUndoDeleteRequested event, Emitter<ExpenseState> emit) {
    final current = state;
    if (current is! ExpenseLoaded || current.recentlyDeleted == null) return;

    _allExpenses = [..._allExpenses, current.recentlyDeleted!];
    emit(_buildState(current.month, current.searchQuery));
  }

  ExpenseLoaded _buildState(
    DateTime month,
    String query, {
    int? pendingDeleteId,
    Expense? recentlyDeleted,
    String? deleteErrorMessage,
  }) {
    final monthExpenses = _allExpenses
        .where((e) => e.date.year == month.year && e.date.month == month.month)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    final visible = query.isEmpty
        ? monthExpenses
        : monthExpenses
            .where((e) => e.merchant.toLowerCase().contains(query.toLowerCase()))
            .toList();

    final totalAmount = monthExpenses.fold<double>(0, (sum, e) => sum + e.amount);

    String? topCategory;
    if (monthExpenses.isNotEmpty) {
      final totalsByCategory = <String, double>{};
      for (final expense in monthExpenses) {
        totalsByCategory[expense.category] =
            (totalsByCategory[expense.category] ?? 0) + expense.amount;
      }
      topCategory =
          totalsByCategory.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    }

    return ExpenseLoaded(
      month: month,
      expenses: visible,
      searchQuery: query,
      totalAmount: totalAmount,
      receiptCount: monthExpenses.length,
      topCategory: topCategory,
      pendingDeleteId: pendingDeleteId,
      recentlyDeleted: recentlyDeleted,
      deleteErrorMessage: deleteErrorMessage,
    );
  }
}
