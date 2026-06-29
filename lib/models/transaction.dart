// lib/models/transaction.dart

enum TransactionType { deposit, topUp }
enum TransactionStatus { success, failed, pending }

class TransactionRecord {
  final String id;
  final TransactionType type;
  final double amount;
  final TransactionStatus status;
  final String? phoneNumber;
  final String description;
  final DateTime timestamp;

  TransactionRecord({
    required this.id,
    required this.type,
    required this.amount,
    required this.status,
    this.phoneNumber,
    required this.description,
    required this.timestamp,
  });
}
