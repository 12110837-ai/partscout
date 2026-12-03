import 'package:flutter/material.dart';
import '../data/demo_requests.dart';
import 'supplier_quotation_screen.dart';

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() =>
      _MyRequestsScreenState();
}

class _MyRequestsScreenState
    extends State<MyRequestsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Requests'),
      ),
      body: demoRequests.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No requests yet',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 8),
            Text('Your submitted requests will appear here.'),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: demoRequests.length,
        itemBuilder: (context, index) {

          final request = demoRequests[index];
          final quotations = demoQuotations
              .where((quotation) => quotation.request == request)
              .toList();

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    request.partName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${request.carBrand} '
                        '${request.carModel} '
                        '${request.year}',
                  ),
                  const SizedBox(height: 8),
                  Text(request.description),
                  const Divider(),
                  Row(
                    children: [
                      const Text('Status: '),
                      Chip(
                        label: Text(request.status),
                        backgroundColor:
                        Colors.orange.shade100,
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          setState(() {
                            demoRequests.removeAt(index);
                          });
                        },
                      ),
                    ],
                  ),
                  if (quotations.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Divider(),
                    const Text(
                      'Supplier Quotations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...quotations.map((quotation) {
                      return Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Price: \$${quotation.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              Text('Availability: ${quotation.availability}'),
                              Text('Delivery: ${quotation.deliveryTime}'),
                              if (quotation.notes.isNotEmpty)
                                Text('Notes: ${quotation.notes}'),
                            ],
                          ),
                        ),
                      );
                    }),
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