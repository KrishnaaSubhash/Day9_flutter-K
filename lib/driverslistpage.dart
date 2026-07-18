import 'package:flutter/material.dart';
import 'package:day9appui/drivers_details_page.dart';

class DriverListPage extends StatelessWidget {
  const DriverListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: const Row(
          children: [
            SizedBox(width: 8),
            Icon(Icons.drive_eta, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              "Drivers",
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// HEADER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Drivers",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "View and manage drivers",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("View All"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// SEARCH
            TextField(
              decoration: InputDecoration(
                hintText: "Search drivers...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// DRIVER LIST
            Expanded(
              child: ListView(
                children: const [
                  DriverTile(
                    name: "Rajesh Kumar",
                    driverId: "DRV001",
                    vehicleNo: "KL 07 AB 1234",
                    active: true,
                  ),
                  DriverTile(
                    name: "Anil Kumar",
                    driverId: "DRV002",
                    vehicleNo: "KL 07 AB 2345",
                    active: true,
                  ),
                  DriverTile(
                    name: "Suresh Babu",
                    driverId: "DRV003",
                    vehicleNo: "KL 07 AB 3456",
                    active: false,
                  ),
                  DriverTile(
                    name: "Manoj Kumar",
                    driverId: "DRV004",
                    vehicleNo: "KL 07 AB 4567",
                    active: true,
                  ),
                  DriverTile(
                    name: "Ramesh Das",
                    driverId: "DRV005",
                    vehicleNo: "KL 07 AB 5678",
                    active: true,
                  ),
                  DriverTile(
                    name: "Ajith Kumar",
                    driverId: "DRV006",
                    vehicleNo: "KL 07 AB 6789",
                    active: false,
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

class DriverTile extends StatelessWidget {
  final String name;
  final String driverId;
  final String vehicleNo;
  final bool active;

  const DriverTile({
    super.key,
    required this.name,
    required this.driverId,
    required this.vehicleNo,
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
            Icons.drive_eta,
            color: Colors.orange,
          ),
        ),

        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text("$driverId • $vehicleNo"),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: active
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                active ? "Active" : "Inactive",
                style: TextStyle(
                  color: active ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right),
          ],
        ),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DriverDetailsPage(
                name: name,
                driverId: driverId,
                vehicleNo: vehicleNo,
                active: active,
              ),
            ),
          );
        },
      ),
    );
  }
}