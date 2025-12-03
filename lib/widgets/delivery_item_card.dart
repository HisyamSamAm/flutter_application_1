import 'package:flutter/material.dart';

class DeliveryItemCard extends StatelessWidget {
  final String invoiceNumber;
  final String destination;
  final String status;

  const DeliveryItemCard({
    Key? key,
    required this.invoiceNumber,
    required this.destination,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: const Icon(
          Icons.local_shipping,
          color: Colors.orange,
          size: 32,
        ),
        title: Text(
          invoiceNumber,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          destination,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        trailing: Text(
          status,
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
