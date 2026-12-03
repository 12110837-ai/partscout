import 'package:flutter/material.dart';
import 'supplier_quotation_screen.dart';

class SupplierMyQuotationsScreen extends StatelessWidget {
  const SupplierMyQuotationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('My Quotations'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: demoQuotations.isEmpty
          ? const Center(
        child: Text(
          'No quotations submitted yet.',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: demoQuotations.length,
        itemBuilder: (context, index) {
          final quotation = demoQuotations[index];
          final request = quotation.request;

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${request.carBrand} ${request.carModel}',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Year: ${request.year}'),
                  Text('Part: ${request.partName}'),
                  Text('Description: ${request.description}'),
                  const Divider(height: 24),
                  Text(
                    'Price: \$${quotation.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Availability: ${quotation.availability}'),
                  Text('Delivery Time: ${quotation.deliveryTime}'),
                  if (quotation.notes.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text('Notes: ${quotation.notes}'),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
