part of 'review_bloc.dart';

sealed class ReviewState extends Equatable {
  const ReviewState();
  @override
  List<Object?> get props => [];
}

final class ReviewEditing extends ReviewState {
  const ReviewEditing({
    required this.receipt,
    required this.category,
    required this.date,
  });
  final ScannedReceipt receipt;
  final String category;
  final DateTime date;
  @override
  List<Object?> get props => [receipt, category, date];
}

final class ReviewSaving extends ReviewState {
  const ReviewSaving({
    required this.receipt,
    required this.category,
    required this.date,
  });
  final ScannedReceipt receipt;
  final String category;
  final DateTime date;
  @override
  List<Object?> get props => [receipt, category, date];
}

final class ReviewSaveSuccess extends ReviewState {
  const ReviewSaveSuccess(this.date);
  final DateTime date;
  @override
  List<Object?> get props => [date];
}

final class ReviewSaveError extends ReviewState {
  const ReviewSaveError({
    required this.message,
    required this.receipt,
    required this.category,
    required this.date,
  });
  final String message;
  final ScannedReceipt receipt;
  final String category;
  final DateTime date;
  @override
  List<Object?> get props => [message, receipt, category, date];
}
