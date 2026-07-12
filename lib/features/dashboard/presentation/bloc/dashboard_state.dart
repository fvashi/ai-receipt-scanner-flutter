part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();
  @override
  List<Object?> get props => [];
}

final class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

final class DashboardEmpty extends DashboardState {
  const DashboardEmpty();
}

final class DashboardLoaded extends DashboardState {
  const DashboardLoaded({
    required this.month,
    required this.totalThisMonth,
    required this.totalLastMonth,
    required this.receiptCount,
    required this.averageAmount,
    required this.topCategory,
    required this.categoryTotals,
    required this.recentExpenses,
    required this.dailySpending,
  });

  final DateTime month;
  final double totalThisMonth;
  final double totalLastMonth;
  final int receiptCount;
  final double averageAmount;
  final String? topCategory;
  final Map<String, double> categoryTotals;
  final List<Expense> recentExpenses;
  final Map<int, double> dailySpending;

  double get differenceVsLastMonth => totalThisMonth - totalLastMonth;

  @override
  List<Object?> get props => [
        month,
        totalThisMonth,
        totalLastMonth,
        receiptCount,
        averageAmount,
        topCategory,
        categoryTotals,
        recentExpenses,
        dailySpending,
      ];
}

final class DashboardError extends DashboardState {
  const DashboardError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
