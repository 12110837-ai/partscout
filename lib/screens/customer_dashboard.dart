import 'search_parts_screen.dart';
import 'my_garage_screen.dart';
import 'package:flutter/material.dart';
import 'request_part_screen.dart';
import 'my_requests_screen.dart';

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('PartScout'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.popUntil(
                context,
                    (route) => route.isFirst,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Customer!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Find the right part for your car',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search car parts...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.5,
                children: [
                  dashboardCard(
                    context,
                    Icons.directions_car,
                    'My Garage',
                  ),
                  dashboardCard(
                    context,
                    Icons.search,
                    'Search Parts',
                  ),
                  dashboardCard(
                    context,
                    Icons.add_circle_outline,
                    'Request a Part',
                  ),

                  dashboardCard(
                    context,
                    Icons.assignment,
                    'My Requests',
                  ),
                ],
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
      color: Colors.white,
      elevation: 3,
      child: InkWell(

        onTap: () {
          if (title == 'My Garage') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MyGarageScreen(),
              ),
            );
          } else if (title == 'Search Parts') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SearchPartsScreen(),
              ),
            );
          } else if (title == 'Request a Part') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const RequestPartScreen(),
              ),
            );
          } else if (title == 'My Requests') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MyRequestsScreen(),
              ),
            );
          }
        },


        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: Colors.blue,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}