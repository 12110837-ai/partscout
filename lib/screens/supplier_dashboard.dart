import 'supplier_requests_screens.dart';
import 'package:flutter/material.dart';
import 'supplier_quotation_screen.dart';
import 'supplier_my_quotations_screen.dart';
import 'supplier_parts_screen.dart';
import 'supplier_shop_profile_screen.dart';


class SupplierDashboard extends StatelessWidget {
  final String email;

  const SupplierDashboard({
    super.key,
    required this.email,
  });

  void openSection(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title section will be available soon.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'PartScout Supplier',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Supplier!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Manage your shop and customer requests.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Dashboard Overview',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: overviewCard(
                    'Available Parts',
                    '12',
                    Icons.inventory_2,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: overviewCard(
                    'New Requests',
                    '5',
                    Icons.notifications_active,
                    Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Manage Your Shop',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.05,
              children: [
                dashboardCard(
                  context,
                  Icons.inventory,
                  'Manage Parts',
                ),
                dashboardCard(
                  context,
                  Icons.assignment,
                  'Customer Requests',
                ),
                dashboardCard(
                  context,
                  Icons.receipt_long,
                  'My Quotations',
                ),
                dashboardCard(
                  context,
                  Icons.store,
                  'Shop Profile',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget overviewCard(
      String title,
      String number,
      IconData icon,
      Color color,
      ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(
              number,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(
      BuildContext context,
      IconData icon,
      String title,
      ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          if (title == 'Customer Requests') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const SupplierRequestsScreen(),
              ),
            );
          } else if (title == 'My Quotations') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SupplierMyQuotationsScreen(),
              ),
            );
          } else if (title == 'Manage Parts') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SupplierPartsScreen(),
              ),
            );
          } else if (title == 'Shop Profile') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SupplierShopProfileScreen(
                  email: email,
                ),
              ),
            );
          } else {
            openSection(context, title);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 38,
                color: Colors.blue,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}