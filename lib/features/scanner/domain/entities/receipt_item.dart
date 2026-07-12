import 'package:equatable/equatable.dart';

class ReceiptItem extends Equatable {
  const ReceiptItem({required this.name, required this.amount});

  final String name;
  final double amount;

  @override
  List<Object?> get props => [name, amount];
}
