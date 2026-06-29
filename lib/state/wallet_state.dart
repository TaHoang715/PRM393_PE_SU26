// lib/state/wallet_state.dart

import 'dart:math';
import 'package:flutter/material.dart';
import '../models/transaction.dart';

class WalletState extends ChangeNotifier {
  double _balance = 2000000.0; // Khởi tạo số dư ví 2.000.000 VNĐ
  bool _isBalanceVisible = true;
  bool _isProcessing = false;
  final List<TransactionRecord> _transactions = [];

  WalletState() {
    // Thêm một số lịch sử giao dịch ban đầu cho sinh động
    _transactions.addAll([
      TransactionRecord(
        id: 'TX${100000 + Random().nextInt(900000)}',
        type: TransactionType.deposit,
        amount: 2000000.0,
        status: TransactionStatus.success,
        description: 'Nạp tiền vào ví từ Ngân hàng liên kết',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
      ),
      TransactionRecord(
        id: 'TX${100000 + Random().nextInt(900000)}',
        type: TransactionType.topUp,
        amount: 50000.0,
        status: TransactionStatus.success,
        phoneNumber: '0987654321',
        description: 'Nạp tiền điện thoại Viettel',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
  }

  // Getters
  double get balance => _balance;
  bool get isBalanceVisible => _isBalanceVisible;
  bool get isProcessing => _isProcessing;
  List<TransactionRecord> get transactions => List.unmodifiable(_transactions);

  // Toggle ẩn/hiện số dư giống MoMo
  void toggleBalanceVisibility() {
    _isBalanceVisible = !_isBalanceVisible;
    notifyListeners();
  }

  // Nạp tiền vào ví
  Future<void> deposit(double amount) async {
    _isProcessing = true;
    notifyListeners();

    // Mô phỏng độ trễ giao dịch
    await Future.delayed(const Duration(seconds: 1));

    _balance += amount;
    _transactions.insert(
      0,
      TransactionRecord(
        id: 'TX${100000 + Random().nextInt(900000)}',
        type: TransactionType.deposit,
        amount: amount,
        status: TransactionStatus.success,
        description: 'Nạp tiền vào ví thành công',
        timestamp: DateTime.now(),
      ),
    );

    _isProcessing = false;
    notifyListeners();
  }

  // Mô phỏng API gửi yêu cầu nạp tiền điện thoại
  Future<Map<String, dynamic>> topUpPhone(String phone, double amount, String carrier) async {
    _isProcessing = true;
    notifyListeners();

    // 1. Mô phỏng API delay (gọi điện lên server nạp tiền)
    await Future.delayed(const Duration(seconds: 2));

    // 2. Kiểm tra số dư ví
    if (_balance < amount) {
      _isProcessing = false;
      notifyListeners();
      return {
        'success': false,
        'message': 'Số dư ví không đủ để thực hiện giao dịch này.',
      };
    }

    // 3. Xử lý trừ tiền và lưu lịch sử giao dịch thành công
    _balance -= amount;
    final transactionId = 'TX${100000 + Random().nextInt(900000)}';
    
    _transactions.insert(
      0,
      TransactionRecord(
        id: transactionId,
        type: TransactionType.topUp,
        amount: amount,
        status: TransactionStatus.success,
        phoneNumber: phone,
        description: 'Nạp tiền điện thoại $carrier cho số $phone',
        timestamp: DateTime.now(),
      ),
    );

    _isProcessing = false;
    notifyListeners();

    return {
      'success': true,
      'transactionId': transactionId,
      'message': 'Giao dịch nạp tiền thành công!',
    };
  }
}
