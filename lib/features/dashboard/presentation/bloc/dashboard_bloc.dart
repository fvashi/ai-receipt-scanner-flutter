import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/notifiers/expense_data_notifier.dart';
import '../../../expenses/domain/entities/expense.dart';
import '../../../expenses/domain/usecases/get_expenses.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@injectable
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._getExpenses, this._dataNotifier) : super(const DashboardInitial()) {
    on<DashboardLoadRequested>(_onLoadRequested);
    // Keeps this dashboard in sync when data changes elsewhere (e.g. Review
    // page save) while this bloc instance is kept alive by
    // StatefulShellRoute.indexedStack — see ExpenseDataNotifier.
    _dataNotifier.addListener(_onExternalChange);
  }

  final GetExpenses _getExpenses;
  final ExpenseDataNotifier _dataNotifier;

  void _onExternalChange() => add(const DashboardLoadRequested());

  @override
  Future<void> close() {
    _dataNotifier.removeListener(_onExternalChange);
    return super.close();
  }

  Future<void> _onLoadRequested(
    DashboardLoadRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());
    try {
      final expenses = await _getExpenses();
      if (expenses.isEmpty) {
        emit(const DashboardEmpty());
        return;
      }

      final now = DateTime.now();
      final thisMonthExpenses = expenses
          .where((e) => e.date.year == now.year && e.date.month == now.month)
          .toList();
      final lastMonthDate = DateTime(now.year, now.month - 1);
      final lastMonthExpenses = expenses
          .where((e) => e.date.year == lastMonthDate.year && e.date.month == lastMonthDate.month)
          .toList();

      final totalThisMonth = thisMonthExpenses.fold<double>(0, (sum, e) => sum + e.amount);
      final totalLastMonth = lastMonthExpenses.fold<double>(0, (sum, e) => sum + e.amount);
      final receiptCount = thisMonthExpenses.length;
      final averageAmount = receiptCount == 0 ? 0.0 : totalThisMonth / receiptCount;

      final categoryTotals = <String, double>{};
      for (final expense in thisMonthExpenses) {
        categoryTotals[expense.category] =
            (categoryTotals[expense.category] ?? 0) + expense.amount;
      }
      String? topCategory;
      if (categoryTotals.isNotEmpty) {
        topCategory = categoryTotals.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
      }

      final recentExpenses = [...expenses]..sort((a, b) => b.date.compareTo(a.date));

      final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
      final dailySpending = <int, double>{
        for (var day = 1; day <= daysInMonth; day++) day: 0,
      };
      for (final expense in thisMonthExpenses) {
        dailySpending[expense.date.day] = (dailySpending[expense.date.day] ?? 0) + expense.amount;
      }

      emit(DashboardLoaded(
        month: DateTime(now.year, now.month),
        totalThisMonth: totalThisMonth,
        totalLastMonth: totalLastMonth,
        receiptCount: receiptCount,
        averageAmount: averageAmount,
        topCategory: topCategory,
        categoryTotals: categoryTotals,
        recentExpenses: recentExpenses.take(5).toList(),
        dailySpending: dailySpending,
      ));
    } catch (_) {
      emit(const DashboardError('Could not load dashboard. Please try again.'));
    }
  }
}
