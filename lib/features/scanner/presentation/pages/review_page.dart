import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../app/injection.dart';
import '../../../../app/router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/entities/scanned_receipt.dart';
import '../bloc/review_bloc.dart';
import '../widgets/review_form_fields.dart';
import '../widgets/save_expense_bar.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key, required this.receipt});

  final ScannedReceipt receipt;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReviewBloc>(param1: receipt),
      child: const _ReviewView(),
    );
  }
}

class _ReviewView extends StatefulWidget {
  const _ReviewView();

  @override
  State<_ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends State<_ReviewView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _merchantController;
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    final receipt = (context.read<ReviewBloc>().state as ReviewEditing).receipt;
    _merchantController = TextEditingController(text: receipt.merchantName ?? '');
    _amountController = TextEditingController(
      text: receipt.totalAmount != null ? receipt.totalAmount!.toStringAsFixed(2) : '',
    );
  }

  @override
  void dispose() {
    _merchantController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(DateTime initialDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      context.read<ReviewBloc>().add(ReviewDateChanged(picked));
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ReviewBloc>().add(SaveExpenseRequested(
          merchantName: _merchantController.text.trim(),
          amount: double.parse(_amountController.text.trim()),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReviewBloc, ReviewState>(
      listener: (context, state) {
        if (state is ReviewSaveSuccess) {
          context.go(AppRoutes.expenses);
          final monthLabel = DateFormat('MMMM yyyy').format(state.date);
          AppSnackBar.success(context, 'Expense saved to $monthLabel ✓');
        } else if (state is ReviewSaveError) {
          AppSnackBar.error(context, state.message);
        }
      },
      builder: (context, state) {
        if (state is ReviewSaveSuccess) {
          return const Scaffold(body: SizedBox.shrink());
        }

        final (receipt, category, date) = switch (state) {
          ReviewEditing(:final receipt, :final category, :final date) ||
          ReviewSaving(:final receipt, :final category, :final date) ||
          ReviewSaveError(:final receipt, :final category, :final date) =>
            (receipt, category, date),
          _ => throw StateError('unreachable'),
        };
        final isSaving = state is ReviewSaving;

        return Scaffold(
          appBar: AppBar(title: const Text('Review Receipt')),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: ReviewFormFields(
                receipt: receipt,
                category: category,
                date: date,
                currencySymbol: currencySymbolFor(receipt.currency),
                merchantController: _merchantController,
                amountController: _amountController,
                onCategorySelected: (value) =>
                    context.read<ReviewBloc>().add(ReviewCategoryChanged(value)),
                onDateTap: () => _pickDate(date),
              ),
            ),
          ),
          bottomNavigationBar: SaveExpenseBar(isSaving: isSaving, onSave: _submit),
        );
      },
    );
  }
}
