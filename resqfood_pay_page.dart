import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ResQFoodPayPage extends StatelessWidget {
  final double balance = 1000000;
  final List<Map<String, dynamic>> transactions = List.generate(5, (index) {
    return {
      'title': 'Transaksi #${index + 1}',
      'description': 'Pembayaran produk',
      'amount': 50000,
      'icon': Icons.attach_money_rounded,
    };
  });

  String formatCurrency(int amount) {
    return NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0).format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ResQFood Pay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Saldo Saat Ini', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: Colors.deepPurple[50],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Row(
                  children: [
                    Icon(Icons.account_balance_wallet_rounded, color: const Color.fromARGB(255, 58, 183, 93), size: 40),
                    const SizedBox(width: 20),
                    Text(
                      formatCurrency(balance.toInt()),
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 58, 183, 102)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Riwayat Transaksi', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: transactions.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final tx = transactions[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green[100],
                        child: Icon(tx['icon'], color: Colors.green),
                      ),
                      title: Text(tx['title'], style: TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(tx['description']),
                      trailing: Text(
                        '- ${formatCurrency(tx['amount'])}',
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
