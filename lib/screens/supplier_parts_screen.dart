import 'package:flutter/material.dart';

class SupplierPartsScreen extends StatefulWidget {
  const SupplierPartsScreen({super.key});

  @override
  State<SupplierPartsScreen> createState() =>
      _SupplierPartsScreenState();
}

class _SupplierPartsScreenState extends State<SupplierPartsScreen> {
  final List<Map<String, dynamic>> parts = [
    {
      'name': 'Brake Pads',
      'brand': 'Mercedes',
      'price': 80.0,
      'availability': 'Available',
    },
    {
      'name': 'Oil Filter',
      'brand': 'BMW',
      'price': 25.0,
      'availability': 'Available',
    },
    {
      'name': 'Air Filter',
      'brand': 'Toyota',
      'price': 20.0,
      'availability': 'Out of Stock',
    },
  ];

  void showPartDialog({int? index}) {
    final nameController = TextEditingController(
      text: index == null ? '' : parts[index]['name'],
    );
    final brandController = TextEditingController(
      text: index == null ? '' : parts[index]['brand'],
    );
    final priceController = TextEditingController(
      text: index == null ? '' : parts[index]['price'].toString(),
    );

    String availability = index == null
        ? 'Available'
        : parts[index]['availability'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(index == null ? 'Add Part' : 'Edit Part'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Part Name',
                      ),
                    ),
                    TextField(
                      controller: brandController,
                      decoration: const InputDecoration(
                        labelText: 'Car Brand',
                      ),
                    ),
                    TextField(
                      controller: priceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Price (USD)',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: availability,
                      decoration: const InputDecoration(
                        labelText: 'Availability',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Available',
                          child: Text('Available'),
                        ),
                        DropdownMenuItem(
                          value: 'Out of Stock',
                          child: Text('Out of Stock'),
                        ),
                        DropdownMenuItem(
                          value: 'On Order',
                          child: Text('On Order'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            availability = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final price = double.tryParse(priceController.text);

                    if (nameController.text.trim().isEmpty ||
                        brandController.text.trim().isEmpty ||
                        price == null ||
                        price <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Enter valid part details and price.'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      final part = {
                        'name': nameController.text.trim(),
                        'brand': brandController.text.trim(),
                        'price': price,
                        'availability': availability,
                      };

                      if (index == null) {
                        parts.add(part);
                      } else {
                        parts[index] = part;
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deletePart(int index) {
    setState(() {
      parts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Manage Parts'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showPartDialog(),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: parts.isEmpty
          ? const Center(child: Text('No parts available. Add a part.'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: parts.length,
        itemBuilder: (context, index) {
          final part = parts[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    part['name'],
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('Car Brand: ${part['brand']}'),
                  Text(
                    'Price: \$${(part['price'] as double).toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(part['availability']),
                    backgroundColor:
                    part['availability'] == 'Available'
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () => showPartDialog(index: index),
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit'),
                      ),
                      TextButton.icon(
                        onPressed: () => deletePart(index),
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                        label: const Text('Delete'),
                      ),
                    ],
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