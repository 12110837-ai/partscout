
import 'package:flutter/material.dart';
import '../data/demo_requests.dart';

class SupplierQuotation {
  final PartRequest request;
  final double price;
  final String availability;
  final String deliveryTime;
  final String notes;

  SupplierQuotation({
    required this.request,
    required this.price,
    required this.availability,
    required this.deliveryTime,
    required this.notes,
  });
}

// Temporary in-memory quotation storage
final List<SupplierQuotation> demoQuotations = [];

class SupplierQuotationScreen extends StatefulWidget {
  final PartRequest request;

  const SupplierQuotationScreen({
    super.key,
    required this.request,
  });

  @override
  State<SupplierQuotationScreen> createState() =>
      _SupplierQuotationScreenState();
}

class _SupplierQuotationScreenState
    extends State<SupplierQuotationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController priceController =
  TextEditingController();

  final TextEditingController deliveryController =
  TextEditingController();

  final TextEditingController notesController =
  TextEditingController();

  String availability = 'Available';

  @override
  void dispose() {
    priceController.dispose();
    deliveryController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void submitQuotation() {
    if (!_formKey.currentState!.validate()) return;

    demoQuotations.add(
      SupplierQuotation(
        request: widget.request,
        price: double.parse(priceController.text),
        availability: availability,
        deliveryTime: deliveryController.text.trim(),
        notes: notesController.text.trim(),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quotation submitted successfully!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final request = widget.request;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Submit Quotation'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Customer Request',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${request.carBrand} ${request.carModel}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Year: ${request.year}'),
                      Text('Part: ${request.partName}'),
                      Text('Description: ${request.description}'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Quotation Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Price (USD)',
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) {
                  final price = double.tryParse(value ?? '');
                  if (price == null || price <= 0) {
                    return 'Enter a valid price';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              DropdownButtonFormField<String>(
                value: availability,
                decoration: const InputDecoration(
                  labelText: 'Availability',
                  prefixIcon: Icon(Icons.inventory),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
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
                    setState(() {
                      availability = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: deliveryController,
                decoration: const InputDecoration(
                  labelText: 'Estimated Delivery Time',
                  hintText: 'Example: 2-3 days',
                  prefixIcon: Icon(Icons.local_shipping),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter delivery time';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Additional Notes',
                  hintText: 'Add any extra information...',
                  prefixIcon: Icon(Icons.notes),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: submitQuotation,
                  icon: const Icon(Icons.send),
                  label: const Text(
                    'Submit Quotation',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}