import 'package:flutter/material.dart';
import '../data/demo_requests.dart';

class RequestPartScreen extends StatefulWidget {
  const RequestPartScreen({super.key});

  @override
  State<RequestPartScreen> createState() =>
      _RequestPartScreenState();
}

class _RequestPartScreenState
    extends State<RequestPartScreen> {

  final formKey = GlobalKey<FormState>();

  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final yearController = TextEditingController();
  final partController = TextEditingController();
  final descriptionController = TextEditingController();

  void submitRequest() {
    if (formKey.currentState!.validate()) {

      demoRequests.add(
        PartRequest(
          carBrand: brandController.text.trim(),
          carModel: modelController.text.trim(),
          year: yearController.text.trim(),
          partName: partController.text.trim(),
          description: descriptionController.text.trim(),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  Widget buildField(
      String label,
      TextEditingController controller, {
        bool requiredField = true,
        bool number = false,
        int lines = 1,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        keyboardType: number
            ? TextInputType.number
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        validator: (value) {
          if (requiredField &&
              (value == null || value.trim().isEmpty)) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  @override
  void dispose() {
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    partController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request a Part'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Find the part you need',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Send a request to suppliers and receive quotations.',
              ),
              const SizedBox(height: 24),

              buildField('Car Brand', brandController),
              buildField('Car Model', modelController),
              buildField(
                'Manufacturing Year',
                yearController,
                number: true,
              ),
              buildField('Part Name', partController),
              buildField(
                'Additional Description',
                descriptionController,
                requiredField: false,
                lines: 4,
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submitRequest,
                  child: const Text('Submit Request'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}