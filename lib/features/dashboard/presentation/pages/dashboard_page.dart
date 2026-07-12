import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../app/auth_state_notifier.dart';
import '../../../../app/injection.dart';
import '../../../../app/router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/widgets/profile_bottom_sheet.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/category_spending_card.dart';
import '../widgets/daily_spending_chart.dart';
import '../widgets/dashboard_empty_state.dart';
import '../widgets/dashboard_shimmer.dart';
import '../widgets/hero_total_card.dart';
import '../widgets/quick_stats_row.dart';
import '../widgets/recent_expenses_section.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardBloc>()..add(const DashboardLoadRequested()),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'ReceiptAI',
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_rounded),
            onPressed: () {
              final user = getIt<AuthStateNotifier>().user;
              if (user != null) ProfileBottomSheet.show(context, user);
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return switch (state) {
            DashboardLoading() || DashboardInitial() => const DashboardShimmer(),
            DashboardError(:final message) => AppErrorView(
                message: message,
                onRetry: () => context.read<DashboardBloc>().add(const DashboardLoadRequested()),
              ),
            DashboardEmpty() =>
              DashboardEmptyState(onScanPressed: () => context.go(AppRoutes.scanner)),
            DashboardLoaded() => _DashboardContent(state: state),
          };
        },
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.state});

  final DashboardLoaded state;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          HeroTotalCard(
            totalThisMonth: state.totalThisMonth,
            difference: state.differenceVsLastMonth,
          ),
          QuickStatsRow(
            receiptCount: state.receiptCount,
            averageAmount: state.averageAmount,
            topCategory: state.topCategory,
          ),
          if (state.categoryTotals.isNotEmpty)
            CategorySpendingCard(
              categoryTotals: state.categoryTotals,
              monthLabel: DateFormat('MMMM').format(state.month),
            ),
          if (state.recentExpenses.isNotEmpty)
            RecentExpensesSection(
              expenses: state.recentExpenses,
              onSeeAll: () => context.go(AppRoutes.expenses),
            ),
          DailySpendingChart(dailySpending: state.dailySpending),
        ],
      ),
    );
  }
}
