import 'package:flutter/material.dart';
import '../data/demo_accounts.dart';

class SupplierShopProfileScreen extends StatefulWidget {
  final String email;

  const SupplierShopProfileScreen({
    super.key,
    required this.email,
  });

  @override
  State<SupplierShopProfileScreen> createState() =>
      _SupplierShopProfileScreenState();
}

class _SupplierShopProfileScreenState
    extends State<SupplierShopProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final shopController = TextEditingController();
  final locationController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final account = demoAccounts[widget.email] ?? {};

    nameController.text = account['name'] ?? '';
    emailController.text = account['email'] ?? widget.email;
    phoneController.text = account['phone'] ?? '';
    shopController.text = account['shop'] ?? '';
    locationController.text = account['location'] ?? '';
  }

  void saveProfile() {
    final account = demoAccounts[widget.email];

    if (account == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Supplier account not found.')),
      );
      return;
    }

    account['name'] = nameController.text.trim();
    account['phone'] = phoneController.text.trim();
    account['shop'] = shopController.text.trim();
    account['location'] = locationController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Shop profile updated successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    shopController.dispose();
    locationController.dispose();
    super.dispose();
  }

  Widget profileField(
      String label,
      TextEditingController controller,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Shop Profile'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.store,
                size: 45,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 25),
            profileField('Owner Name', nameController, Icons.person),
            profileField('Email', emailController, Icons.email),
            profileField('Phone Number', phoneController, Icons.phone),
            profileField('Shop Name', shopController, Icons.store),
            profileField(
              'Shop Location',
              locationController,
              Icons.location_on,
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: saveProfile,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Changes',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}