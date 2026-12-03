import 'package:flutter/material.dart';
import '../data/demo_accounts.dart';

class RegisterScreen extends StatefulWidget {
  final String role;

  const RegisterScreen({
    super.key,
    required this.role,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final shopController = TextEditingController();
  final locationController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    shopController.dispose();
    locationController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  Widget buildField(
      String label,
      TextEditingController controller, {
        bool password = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: password,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }

          if (label == 'Email' && !value.contains('@')) {
            return 'Enter a valid email';
          }

          if (label == 'Password' && value.length < 6) {
            return 'Minimum 6 characters';
          }

          if (label == 'Confirm Password' &&
              value != passwordController.text) {
            return 'Passwords do not match';
          }

          return null;
        },
      ),
    );
  }

  void createAccount() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final email = emailController.text.trim().toLowerCase();

    if (demoAccounts.containsKey(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email already registered'),
        ),
      );
      return;
    }

    demoAccounts[email] = {
      'name': nameController.text.trim(),
      'email': email,
      'phone': phoneController.text.trim(),
      'password': passwordController.text,
      'role': widget.role,
      'shop': shopController.text.trim(),
      'location': locationController.text.trim(),
    };

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully'),
      ),
    );

    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10243D),
      appBar: AppBar(
        title: Text('${widget.role} Registration'),
        backgroundColor: const Color(0xFF10243D),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Form(
                key: formKey,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Icon(
                          widget.role == 'Supplier'
                              ? Icons.store_rounded
                              : Icons.person_add_alt_1,
                          size: 65,
                          color: const Color(0xFF168BC5),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF10243D),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          'Register as ${widget.role}',
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      buildField('Full Name', nameController),
                      buildField('Email', emailController),
                      buildField('Phone Number', phoneController),

                      if (widget.role == 'Supplier') ...[
                        buildField('Shop Name', shopController),
                        buildField('Shop Location', locationController),
                      ],

                      buildField(
                        'Password',
                        passwordController,
                        password: true,
                      ),
                      buildField(
                        'Confirm Password',
                        confirmController,
                        password: true,
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: createAccount,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF168BC5),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Create Account',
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
            ),
          ),
        ),
      ),
    );
  }
}
