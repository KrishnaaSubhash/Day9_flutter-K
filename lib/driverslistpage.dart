import 'package:day9appui/drivers_details_page.dart';
import 'package:flutter/material.dart';


class DriverListPage extends StatelessWidget {
  const DriverListPage({super.key});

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
            Icon(Icons.drive_eta, color: Colors.blue),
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
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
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
                        style: TextStyle(
                          color: Colors.grey,
                        ),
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
                  borderRadius:
                      BorderRadius.circular(14),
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
                    id: "DRV001",
                    bus: "Bus 01",
                    active: true,
                  ),

                  DriverTile(
                    name: "Anil Kumar",
                    id: "DRV002",
                    bus: "Bus 02",
                    active: true,
                  ),

                  DriverTile(
                    name: "Suresh Babu",
                    id: "DRV003",
                    bus: "Bus 03",
                    active: false,
                  ),

                  DriverTile(
                    name: "Manoj Kumar",
                    id: "DRV004",
                    bus: "Bus 04",
                    active: true,
                  ),

                  DriverTile(
                    name: "Ramesh Das",
                    id: "DRV005",
                    bus: "Bus 05",
                    active: true,
                  ),

                  DriverTile(
                    name: "Ajith Kumar",
                    id: "DRV006",
                    bus: "Bus 06",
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
  final String id;
  final String bus;
  final bool active;

  const DriverTile({
    super.key,
    required this.name,
    required this.id,
    required this.bus,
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
            Icons.person,
            color: Colors.orange,
          ),
        ),

        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text("$id • $bus"),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DriverDetailsPage(
                name: name,
                id: id,
                bus: bus,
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
                vertical: 5,
              ),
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