import 'package:flutter/material.dart';

final List<Map<String, String>> garageVehicles = [];

class MyGarageScreen extends StatefulWidget {
  const MyGarageScreen({super.key});

  @override
  State<MyGarageScreen> createState() =>
      _MyGarageScreenState();
}

class _MyGarageScreenState extends State<MyGarageScreen> {
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final yearController = TextEditingController();

  @override
  void dispose() {
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    super.dispose();
  }

  void addVehicle() {
    brandController.clear();
    modelController.clear();
    yearController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Vehicle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: brandController,
                  decoration: const InputDecoration(
                    labelText: 'Car Brand',
                    hintText: 'BMW',
                  ),
                ),
                TextField(
                  controller: modelController,
                  decoration: const InputDecoration(
                    labelText: 'Car Model',
                    hintText: '320i',
                  ),
                ),
                TextField(
                  controller: yearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Year',
                    hintText: '2018',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final year = int.tryParse(
                  yearController.text.trim(),
                );

                if (brandController.text.trim().isEmpty ||
                    modelController.text.trim().isEmpty ||
                    year == null ||
                    year < 1900 ||
                    year > DateTime.now().year + 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please enter valid vehicle details',
                      ),
                    ),
                  );
                  return;
                }

                setState(() {
                  garageVehicles.add({
                    'brand': brandController.text.trim(),
                    'model': modelController.text.trim(),
                    'year': year.toString(),
                  });
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Save Vehicle'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('My Garage'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: garageVehicles.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car,
              size: 90,
              color: Colors.grey,
            ),
            SizedBox(height: 15),
            Text(
              'No vehicles added yet',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text('Add your first vehicle'),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: garageVehicles.length,
        itemBuilder: (context, index) {
          final vehicle = garageVehicles[index];

          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.directions_car,
                size: 40,
                color: Colors.blue,
              ),
              title: Text(
                "${vehicle['brand']} ${vehicle['model']}",
              ),
              subtitle: Text(vehicle['year']!),
              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    garageVehicles.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addVehicle,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Vehicle'),
      ),
    );
  }
}
