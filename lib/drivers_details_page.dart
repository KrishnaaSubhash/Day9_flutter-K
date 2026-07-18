import 'package:flutter/material.dart';

class DriverDetailsPage extends StatelessWidget {
  final String name;
  final String id;
  final String bus;
  final bool active;

  const DriverDetailsPage({
    super.key,
    required this.name,
    required this.id,
    required this.bus,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Driver Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Center(
                  child: CircleAvatar(
                    radius: 40,
                    child: Icon(
                      Icons.person,
                      size: 40,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                detailRow("Name", name),
                detailRow("Driver ID", id),
                detailRow("Assigned Bus", bus),
                detailRow(
                  "Status",
                  active ? "Active" : "Inactive",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}