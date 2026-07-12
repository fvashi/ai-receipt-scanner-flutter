part of 'review_bloc.dart';

sealed class ReviewEvent extends Equatable {
  const ReviewEvent();
  @override
  List<Object?> get props => [];
}

final class ReviewCategoryChanged extends ReviewEvent {
  const ReviewCategoryChanged(this.category);
  final String category;
  @override
  List<Object?> get props => [category];
}

final class ReviewDateChanged extends ReviewEvent {
  const ReviewDateChanged(this.date);
  final DateTime date;
  @override
  List<Object?> get props => [date];
}

final class SaveExpenseRequested extends ReviewEvent {
  const SaveExpenseRequested({
    required this.merchantName,
    required this.amount,
  });
  final String merchantName;
  final double amount;
  @override
  List<Object?> get props => [merchantName, amount];
}
