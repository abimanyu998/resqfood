import 'package:flutter/material.dart';

class VoucherPage extends StatelessWidget {
  final List<Map<String, String>> vouchers = List.generate(5, (_) {
    return {
      'title': 'Voucher Diskon 10%',
      'validity': 'Berlaku hingga 30 Juni 2025',
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Voucher Saya')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.separated(
          itemCount: vouchers.length,
          separatorBuilder: (_, __) => SizedBox(height: 12),
          itemBuilder: (context, index) {
            final voucher = vouchers[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              color: Colors.orange[50],
              child: ListTile(
                leading: Icon(Icons.card_giftcard_rounded, color: Colors.deepOrange),
                title: Text(voucher['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(voucher['validity']!),
                trailing: Icon(Icons.chevron_right),
              ),
            );
          },
        ),
      ),
    );
  }
}
