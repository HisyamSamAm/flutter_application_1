import 'package:flutter/material.dart';
import '../widgets/delivery_item_card.dart';

class DeliveryListPage extends StatelessWidget {
  const DeliveryListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengiriman'),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: const [
          DeliveryItemCard(
            invoiceNumber: 'INV-2024001',
            destination: 'Jl. Merdeka No. 10, Bandung',
            status: 'Proses',
          ),
          DeliveryItemCard(
            invoiceNumber: 'INV-2024002',
            destination: 'Jl. Sudirman No. 25, Jakarta',
            status: 'Proses',
          ),
          DeliveryItemCard(
            invoiceNumber: 'INV-2024003',
            destination: 'Jl. Asia Afrika No. 5, Bandung',
            status: 'Proses',
          ),
          DeliveryItemCard(
            invoiceNumber: 'INV-2024004',
            destination: 'Jl. Gatot Subroto No. 100, Surabaya',
            status: 'Proses',
          ),
        ],
      ),
    );
  }
}
