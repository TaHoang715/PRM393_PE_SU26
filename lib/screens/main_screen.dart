// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../state/wallet_state.dart';
import '../models/transaction.dart';
import 'topup_receipt_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    'Ví của tôi',
    'Nạp tiền điện thoại',
    'Lịch sử giao dịch',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFA00060),
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          WalletTab(),
          TopUpTab(),
          HistoryTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFFA00060),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Ví của tôi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_android),
            label: 'Nạp ĐT',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Lịch sử',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 1. WALLET TAB
// ==========================================
class WalletTab extends StatelessWidget {
  const WalletTab({super.key});

  @override
  Widget build(BuildContext context) {
    final walletState = context.watch<WalletState>();
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner đặc trưng MoMo
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFA00060),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Số dư khả dụng',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        walletState.isBalanceVisible
                            ? currencyFormat.format(walletState.balance)
                            : '*******',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          walletState.isBalanceVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.white70,
                        ),
                        onPressed: walletState.toggleBalanceVisibility,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Các chức năng chính
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dịch vụ của bạn',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)),
                  ),
                  const SizedBox(height: 12),
                  
                  // Card Nạp tiền vào ví
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFCE4EC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.add_card, color: Color(0xFFA00060), size: 28),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Nạp tiền vào ví',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Nạp từ ngân hàng liên kết',
                                  style: TextStyle(color: Colors.grey, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA00060),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                            ),
                            onPressed: () => _showDepositDialog(context),
                            child: const Text('Nạp tiền', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  
                  // Card Thông tin cá nhân/Chữ ký sinh viên
                  Card(
                    color: Colors.amber.shade50,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          const Icon(Icons.info, color: Colors.orange, size: 28),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Mã Số Sinh Viên: SE192121',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.brown),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Thực hành lập trình di động Flutter',
                                  style: TextStyle(color: Colors.brown, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Hộp thoại Nạp tiền vào ví
  void _showDepositDialog(BuildContext context) {
    final txtController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    bool isDialogLoading = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Text('Nạp tiền vào ví', style: TextStyle(fontWeight: FontWeight.bold)),
              content: isDialogLoading
                  ? const SizedBox(
                      height: 100,
                      child: Center(
                        child: CircularProgressIndicator(color: Color(0xFFA00060)),
                      ),
                    )
                  : Form(
                      key: formKey,
                      child: TextFormField(
                        controller: txtController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: const InputDecoration(
                          labelText: 'Số tiền nạp (VNĐ)',
                          hintText: 'Nhập số tiền e.g. 50000',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Vui lòng nhập số tiền';
                          }
                          final num = double.tryParse(value);
                          if (num == null || num <= 0) {
                            return 'Số tiền phải lớn hơn 0';
                          }
                          return null;
                        },
                      ),
                    ),
              actions: isDialogLoading
                  ? []
                  : [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Hủy', style: TextStyle(color: Colors.grey)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFA00060)),
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            final amount = double.parse(txtController.text);
                            setState(() {
                              isDialogLoading = true;
                            });

                            // Gọi hàm deposit (độ trễ 1 giây)
                            await Provider.of<WalletState>(context, listen: false).deposit(amount);

                            if (context.mounted) {
                              Navigator.of(context).pop(); // Đóng dialog nạp tiền
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Nạp tiền vào ví thành công!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          }
                        },
                        child: const Text('Xác nhận', style: TextStyle(color: Colors.white)),
                      ),
                    ],
            );
          },
        );
      },
    );
  }
}

// ==========================================
// 2. PHONE TOP-UP TAB
// ==========================================
class TopUpTab extends StatefulWidget {
  const TopUpTab({super.key});

  @override
  State<TopUpTab> createState() => _TopUpTabState();
}

class _TopUpTabState extends State<TopUpTab> {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  String _selectedCarrier = 'Viettel';
  double _selectedAmount = 50000.0;

  final List<String> _carriers = ['Viettel', 'Mobifone', 'Vinaphone', 'Vietnamobile'];
  final List<double> _amounts = [10000, 20000, 50000, 100000, 200000, 500000];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final walletState = context.watch<WalletState>();
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: walletState.isProcessing
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFFA00060)),
                  SizedBox(height: 16),
                  Text('Đang kết nối API nạp tiền, vui lòng chờ...', style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Số dư ví hiện tại
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Số dư ví hiện tại:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            currencyFormat.format(walletState.balance),
                            style: const TextStyle(
                              color: Color(0xFFA00060),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Nhập Số điện thoại',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    // Số điện thoại
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        hintText: 'Nhập số điện thoại cần nạp',
                        prefixIcon: Icon(Icons.phone),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Vui lòng nhập số điện thoại';
                        }
                        if (value.trim().length != 10 || !value.trim().startsWith('0')) {
                          return 'Số điện thoại không hợp lệ (gồm 10 số và bắt đầu bằng số 0)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Chọn Nhà mạng',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    // Nhà mạng Dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black38),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCarrier,
                          isExpanded: true,
                          items: _carriers.map((String carrier) {
                            return DropdownMenuItem<String>(
                              value: carrier,
                              child: Text(carrier),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            if (newValue != null) {
                              setState(() {
                                _selectedCarrier = newValue;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Chọn Mệnh giá nạp',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    // Grid chọn Mệnh giá
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 2.2,
                      ),
                      itemCount: _amounts.length,
                      itemBuilder: (context, index) {
                        final amt = _amounts[index];
                        final isSelected = _selectedAmount == amt;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedAmount = amt;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFFCE4EC) : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? const Color(0xFFA00060) : Colors.black12,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              currencyFormat.format(amt),
                              style: TextStyle(
                                color: isSelected ? const Color(0xFFA00060) : Colors.black87,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),

                    // Button Nạp tiền
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFA00060),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () => _handleTopUp(context),
                        child: const Text(
                          'Nạp ngay',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  void _handleTopUp(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final phone = _phoneController.text.trim();
      final amount = _selectedAmount;
      final carrier = _selectedCarrier;

      // Gọi API nạp tiền giả lập qua provider
      final result = await Provider.of<WalletState>(context, listen: false)
          .topUpPhone(phone, amount, carrier);

      if (context.mounted) {
        if (result['success'] == true) {
          // Giao dịch thành công -> Sang màn hóa đơn
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => TopUpReceiptScreen(
                transactionId: result['transactionId'],
                phoneNumber: phone,
                amount: amount,
                carrier: carrier,
                timestamp: DateTime.now(),
              ),
            ),
          );
          _phoneController.clear(); // Reset form
        } else {
          // Báo lỗi bằng ShowDialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Giao dịch thất bại', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              content: Text(result['message']),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Đóng'),
                ),
              ],
            ),
          );
        }
      }
    }
  }
}

// ==========================================
// 3. HISTORY TAB
// ==========================================
class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final walletState = context.watch<WalletState>();
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: walletState.transactions.isEmpty
          ? const Center(child: Text('Chưa có giao dịch nào thực hiện', style: TextStyle(color: Colors.grey)))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              itemCount: walletState.transactions.length,
              itemBuilder: (context, index) {
                final tx = walletState.transactions[index];
                final isDeposit = tx.type == TransactionType.deposit;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 1,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDeposit ? Colors.green.shade50 : const Color(0xFFFCE4EC),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isDeposit ? Icons.arrow_downward : Icons.arrow_upward,
                        color: isDeposit ? Colors.green : const Color(0xFFA00060),
                        size: 24,
                      ),
                    ),
                    title: Text(
                      tx.description,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          'Mã giao dịch: ${tx.id}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dateFormat.format(tx.timestamp),
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: Text(
                      '${isDeposit ? "+" : "-"}${currencyFormat.format(tx.amount)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDeposit ? Colors.green : const Color(0xFFA00060),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
