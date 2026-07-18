import 'package:flutter/material.dart';
import 'bus_details_page.dart';

class BusListPage extends StatelessWidget {
  const BusListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: const [
            SizedBox(width: 8),
            Icon(Icons.directions_bus, color: Colors.blue),
            SizedBox(width: 8),
            Text(
              "Buses",
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bus List",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "View and manage buses",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("View All"),
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              decoration: InputDecoration(
                hintText: "Search buses...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView(
                children: const [

                  BusTile(
                    busNo: "KL 07 AB 1234",
                    route: "Kochi - Aluva",
                    driver: "Rajesh",
                    active: true,
                  ),

                  BusTile(
                    busNo: "KL 07 CD 5678",
                    route: "Kakkanad",
                    driver: "Anil",
                    active: true,
                  ),

                  BusTile(
                    busNo: "KL 07 EF 9876",
                    route: "Thrippunithura",
                    driver: "Suresh",
                    active: false,
                  ),

                  BusTile(
                    busNo: "KL 07 GH 2244",
                    route: "Edappally",
                    driver: "Manoj",
                    active: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BusTile extends StatelessWidget {
  final String busNo;
  final String route;
  final String driver;
  final bool active;

  const BusTile({
    super.key,
    required this.busNo,
    required this.route,
    required this.driver,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.orange.shade100,
          child: const Icon(
            Icons.directions_bus,
            color: Colors.orange,
          ),
        ),

        title: Text(
          busNo,
          style: const TextStyle(
              fontWeight: FontWeight.bold),
        ),

        subtitle: Text("$route • $driver"),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BusDetailsPage(
                busNo: busNo,
                route: route,
                driver: driver,
                active: active,
              ),
            ),
          );
        },

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5),
              decoration: BoxDecoration(
                color: active
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius:
                    BorderRadius.circular(20),
              ),
              child: Text(
                active
                    ? "Active"
                    : "Inactive",
                style: TextStyle(
                  color: active
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 8),

            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}