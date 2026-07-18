import 'package:flutter/material.dart';

class BusDetailsPage extends StatelessWidget {
  final String busNo;
  final String route;
  final String driver;
  final bool active;

  const BusDetailsPage({
    super.key,
    required this.busNo,
    required this.route,
    required this.driver,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Bus Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                const Center(
                  child: CircleAvatar(
                    radius: 45,
                    child: Icon(
                      Icons.directions_bus,
                      size: 45,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                detailRow("Bus Number", busNo),
                detailRow("Route", route),
                detailRow("Driver", driver),

                detailRow(
                  "Status",
                  active
                      ? "Active"
                      : "Inactive",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget detailRow(
      String title,
      String value,
      ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 12),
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