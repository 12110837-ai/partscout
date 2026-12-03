import 'supplier_quotation_screen.dart';
import 'package:flutter/material.dart';
import '../data/demo_requests.dart';

class SupplierRequestsScreen extends StatelessWidget {
  const SupplierRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Customer Requests'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: demoRequests.isEmpty
          ? const Center(
        child: Text(
          'No customer requests available.',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: demoRequests.length,
        itemBuilder: (context, index) {
          final request = demoRequests[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.directions_car,
                        color: Colors.blue,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${request.carBrand} ${request.carModel}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        label: Text(request.status),
                        backgroundColor:
                        request.status == 'Pending'
                            ? Colors.orange.shade100
                            : Colors.green.shade100,
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text('Year: ${request.year}'),

                  const SizedBox(height: 6),

                  Text(
                    'Part: ${request.partName}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text('Description: ${request.description}'),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Request Details'),
                            content: Text(
                              'Vehicle: ${request.carBrand} ${request.carModel}\n'
                                  'Year: ${request.year}\n'
                                  'Part: ${request.partName}\n'
                                  'Description: ${request.description}\n'
                                  'Status: ${request.status}',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.visibility),
                      label: const Text('View Details'),
                    ),
                  ),
                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SupplierQuotationScreen(
                              request: request,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.send),
                      label: const Text('Send Quotation'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
