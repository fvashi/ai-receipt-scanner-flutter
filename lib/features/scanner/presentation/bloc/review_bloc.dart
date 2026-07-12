import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../expenses/domain/entities/expense.dart';
import '../../../expenses/domain/usecases/save_expense.dart';
import '../../domain/entities/scanned_receipt.dart';

part 'review_event.dart';
part 'review_state.dart';

@injectable
class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  ReviewBloc(this._saveExpense, @factoryParam ScannedReceipt receipt)
      : super(
          ReviewEditing(
            receipt: receipt,
            category: receipt.category ?? ExpenseCategories.all.last,
            date: receipt.date ?? DateTime.now(),
          ),
        ) {
    on<ReviewCategoryChanged>(_onCategoryChanged);
    on<ReviewDateChanged>(_onDateChanged);
    on<SaveExpenseRequested>(_onSaveExpenseRequested);
  }

  final SaveExpense _saveExpense;

  void _onCategoryChanged(ReviewCategoryChanged event, Emitter<ReviewState> emit) {
    final current = state;
    if (current is ReviewEditing) {
      emit(ReviewEditing(
        receipt: current.receipt,
        category: event.category,
        date: current.date,
      ));
    }
  }

  void _onDateChanged(ReviewDateChanged event, Emitter<ReviewState> emit) {
    final current = state;
    if (current is ReviewEditing) {
      emit(ReviewEditing(
        receipt: current.receipt,
        category: current.category,
        date: event.date,
      ));
    }
  }

  Future<void> _onSaveExpenseRequested(
    SaveExpenseRequested event,
    Emitter<ReviewState> emit,
  ) async {
    final current = state;
    if (current is! ReviewEditing) return;

    emit(ReviewSaving(
      receipt: current.receipt,
      category: current.category,
      date: current.date,
    ));
    try {
      await _saveExpense(Expense(
        id: 0,
        merchant: event.merchantName,
        amount: event.amount,
        date: current.date,
        category: current.category,
        imagePath: current.receipt.imageFile.path,
      ));
      emit(ReviewSaveSuccess(current.date));
    } catch (_) {
      emit(ReviewSaveError(
        message: 'Could not save expense. Storage may be full.',
        receipt: current.receipt,
        category: current.category,
        date: current.date,
      ));
    }
  }
}
