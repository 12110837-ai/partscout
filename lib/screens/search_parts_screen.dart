import 'package:flutter/material.dart';

class SearchPartsScreen extends StatefulWidget {
  const SearchPartsScreen({super.key});

  @override
  State<SearchPartsScreen> createState() =>
      _SearchPartsScreenState();
}

class _SearchPartsScreenState
    extends State<SearchPartsScreen> {

  String searchQuery = '';

  final List<Map<String, String>> parts = [
    {
      'name': 'Brake Pads',
      'car': 'Mercedes C300',
      'number': 'BP001',
      'price': '65',
      'supplier': 'Auto Parts Shop',
      'status': 'In Stock',
    },
    {
      'name': 'Oil Filter',
      'car': 'BMW 320i',
      'number': 'OF002',
      'price': '20',
      'supplier': 'German Auto Parts',
      'status': 'In Stock',
    },
    {
      'name': 'Air Filter',
      'car': 'Toyota Corolla',
      'number': 'AF003',
      'price': '25',
      'supplier': 'Auto Parts Shop',
      'status': 'In Stock',
    },
    {
      'name': 'Front Headlight',
      'car': 'Mercedes C300',
      'number': 'HL004',
      'price': '180',
      'supplier': 'German Auto Parts',
      'status': 'In Stock',
    },
    {
      'name': 'Car Battery',
      'car': 'Hyundai Accent',
      'number': 'BT005',
      'price': '95',
      'supplier': 'Auto Parts Shop',
      'status': 'Out of Stock',
    },
  ];

  @override
  Widget build(BuildContext context) {

    final filteredParts = parts.where((part) {
      final query = searchQuery.toLowerCase();

      return part['name']!.toLowerCase().contains(query) ||
          part['car']!.toLowerCase().contains(query) ||
          part['number']!.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text('Search Parts'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value.trim();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search name, car or part number',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          Expanded(
            child: filteredParts.isEmpty
                ? const Center(
              child: Text('No parts found'),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredParts.length,
              itemBuilder: (context, index) {

                final part = filteredParts[index];

                return Card(
                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.build_circle,
                      size: 40,
                      color: Colors.blue,
                    ),

                    title: Text(
                      part['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(part['car']!),
                        Text(part['supplier']!),
                        Text(
                          part['status']!,
                          style: TextStyle(
                            color: part['status'] ==
                                'In Stock'
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),

                    trailing: Text(
                      '\$${part['price']}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(part['name']!),
                            content: Column(
                              mainAxisSize:
                              MainAxisSize.min,
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text("Car: ${part['car']}"),
                                Text("Part Number: ${part['number']}"),
                                Text("Supplier: ${part['supplier']}"),
                                Text("Price: \$${part['price']}"),
                                Text("Status: ${part['status']}"),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Close'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}