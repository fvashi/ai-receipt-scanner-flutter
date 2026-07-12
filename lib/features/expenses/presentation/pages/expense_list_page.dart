import 'dart:io';
import 'package:csv/csv.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../app/injection.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../bloc/expense_bloc.dart';
import '../widgets/expense_card.dart';
import '../widgets/expense_empty_state.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../widgets/expense_search_bar.dart';
import '../widgets/monthly_summary_strip.dart';
import '../widgets/search_empty_state.dart';
import '../widgets/shimmer_card.dart';

class ExpenseListPage extends StatelessWidget {
  const ExpenseListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExpenseBloc>()..add(const ExpenseLoadRequested()),
      child: const _ExpenseListView(),
    );
  }
}

class _ExpenseListView extends StatefulWidget {
  const _ExpenseListView();

  @override
  State<_ExpenseListView> createState() => _ExpenseListViewState();
}

class _ExpenseListViewState extends State<_ExpenseListView> {
  bool _isSearchVisible = false;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() => _isSearchVisible = !_isSearchVisible);
    if (!_isSearchVisible) {
      _searchController.clear();
      context.read<ExpenseBloc>().add(const ExpenseSearchChanged(''));
    }
  }

  Future<void> _exportCsv(ExpenseLoaded state) async {
    final rows = <List<String>>[
      ['Merchant', 'Amount', 'Date', 'Category'],
      for (final expense in state.expenses)
        [
          expense.merchant,
          expense.amount.toStringAsFixed(2),
          DateFormat('yyyy-MM-dd').format(expense.date),
          expense.category,
        ],
    ];
    try {
      final csvData = const ListToCsvConverter().convert(rows);
      final directory = await getTemporaryDirectory();
      final monthLabel = DateFormat('MMMM_yyyy').format(state.month);
      final file = File('${directory.path}/expenses_$monthLabel.csv');
      await file.writeAsString(csvData);
      if (!mounted) return;
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'My expenses for ${DateFormat('MMMM yyyy').format(state.month)}',
      );
    } catch (_) {
      if (mounted) AppSnackBar.error(context, 'Could not create export file.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ExpenseBloc, ExpenseState>(
          listenWhen: (previous, current) =>
              current is ExpenseLoaded &&
              current.recentlyDeleted != null &&
              !(previous is ExpenseLoaded &&
                  previous.recentlyDeleted == current.recentlyDeleted),
          listener: (context, state) {
            AppSnackBar.info(
              context,
              'Expense deleted',
              duration: const Duration(seconds: 5),
              action: SnackBarAction(
                label: 'Undo',
                textColor: Colors.white,
                onPressed: () =>
                    context.read<ExpenseBloc>().add(const ExpenseUndoDeleteRequested()),
              ),
            );
          },
        ),
        BlocListener<ExpenseBloc, ExpenseState>(
          listenWhen: (previous, current) =>
              current is ExpenseLoaded &&
              current.deleteErrorMessage != null &&
              !(previous is ExpenseLoaded &&
                  previous.deleteErrorMessage == current.deleteErrorMessage),
          listener: (context, state) {
            AppSnackBar.error(context, (state as ExpenseLoaded).deleteErrorMessage!);
          },
        ),
      ],
      child: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          final month = state is ExpenseLoaded ? state.month : DateTime.now();
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: state is ExpenseLoaded
                        ? () => context
                            .read<ExpenseBloc>()
                            .add(const ExpensePreviousMonthRequested())
                        : null,
                  ),
                  Expanded(
                    child: Center(child: Text(DateFormat('MMMM yyyy').format(month))),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: state is ExpenseLoaded
                        ? () =>
                            context.read<ExpenseBloc>().add(const ExpenseNextMonthRequested())
                        : null,
                  ),
                ],
              ),
              actions: [
                IconButton(icon: const Icon(Icons.search_rounded), onPressed: _toggleSearch),
                IconButton(
                  icon: const Icon(Icons.ios_share_rounded),
                  onPressed: state is ExpenseLoaded && state.expenses.isNotEmpty
                      ? () => _exportCsv(state)
                      : null,
                ),
              ],
            ),
            body: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  height: _isSearchVisible ? 56 : 0,
                  clipBehavior: Clip.hardEdge,
                  decoration: const BoxDecoration(),
                  child: ExpenseSearchBar(
                    controller: _searchController,
                    onChanged: (query) =>
                        context.read<ExpenseBloc>().add(ExpenseSearchChanged(query)),
                  ),
                ),
                if (state is ExpenseLoaded)
                  MonthlySummaryStrip(
                    totalAmount: state.totalAmount,
                    receiptCount: state.receiptCount,
                    topCategory: state.topCategory,
                  ),
                Expanded(child: _buildBody(context, state)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, ExpenseState state) {
    return switch (state) {
      ExpenseLoading() || ExpenseInitial() => ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: 5,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (_, _) => const ShimmerCard(),
        ),
      ExpenseError(:final message) => AppErrorView(
          message: message,
          onRetry: () => context.read<ExpenseBloc>().add(const ExpenseLoadRequested()),
        ),
      ExpenseLoaded(:final expenses, :final searchQuery)
          when expenses.isEmpty && searchQuery.isNotEmpty =>
        SearchEmptyState(query: searchQuery),
      ExpenseLoaded(:final expenses) when expenses.isEmpty =>
        ExpenseEmptyState(monthLabel: DateFormat('MMMM').format(state.month)),
      ExpenseLoaded(:final expenses) => ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: expenses.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (_, index) => ExpenseCard(
            expense: expenses[index],
            onDismissed: () =>
                context.read<ExpenseBloc>().add(ExpenseDeleteRequested(expenses[index].id)),
          ),
        ),
    };
  }
}
