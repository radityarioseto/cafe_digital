import 'package:flutter/material.dart';
import 'receipt_page.dart';

class PaymentPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final int total;

  const PaymentPage({super.key, required this.cartItems, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Pembayaran"),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.brown[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    "Total Pembayaran",
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Rp $total",
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Pilihan metode pembayaran
            Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Bayar tunai langsung ke receipt
                    final items = cartItems
                        .map((e) => ReceiptItem(
                              name: e['item'].name,
                              price: e['item'].price,
                              qty: e['qty'],
                            ))
                        .toList();

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ReceiptPage(
                          items: items,
                          total: total,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.money),
                  label: const Text("Bayar Tunai"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    // Bayar via QRIS
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Bayar via QRIS"),
                        content: Image.asset(
                          "assets/images/qris.webp",
                          width: 200,
                          height: 200,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Batal"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              final items = cartItems
                                  .map((e) => ReceiptItem(
                                        name: e['item'].name,
                                        price: e['item'].price,
                                        qty: e['qty'],
                                      ))
                                  .toList();

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ReceiptPage(
                                    items: items,
                                    total: total,
                                  ),
                                ),
                              );
                            },
                            child: const Text("Bayar Sekarang"),
                          )
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.qr_code),
                  label: const Text("Bayar QRIS"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown[700],
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
