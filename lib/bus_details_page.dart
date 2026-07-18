import 'package:flutter/material.dart';

class BusDetailsPage extends StatelessWidget {
  final String busNo;
  final String numberPlate;
  final String route;
  final String driverName;
  final bool active;

  const BusDetailsPage({
    super.key,
    required this.busNo,
    required this.numberPlate,
    required this.route,
    required this.driverName,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Bus Details",
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            children: [
              /// PROFILE CARD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE8EAF6),
                      Color(0xFFF5F7FB),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.indigo.shade100,
                      child: const Icon(
                        Icons.directions_bus,
                        size: 45,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            busNo,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            numberPlate,
                            style: const TextStyle(
                              color: Colors.indigo,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Chip(
                            label: Text(
                              active ? "Active" : "Inactive",
                            ),
                            backgroundColor: active
                                ? const Color(0xFFE8F5E9)
                                : const Color(0xFFFFEBEE),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Driver : $driverName",
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "Route : $route",
                            style: const TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// ACTION BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _ActionButton(
                    icon: Icons.location_on,
                    label: "Track",
                  ),
                  _ActionButton(
                    icon: Icons.person,
                    label: "Driver",
                  ),
                  _ActionButton(
                    icon: Icons.people,
                    label: "Students",
                  ),
                  _ActionButton(
                    icon: Icons.route,
                    label: "Route",
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// BUS INFORMATION
              _sectionTitle("Bus Information"),
              _infoCard([
                _infoRow("Bus Number", busNo),
                _infoRow("Number Plate", numberPlate),
                _infoRow("Route", route),
                _infoRow("Driver", driverName),
                _infoRow("Bus Type", "School Bus"),
                _infoRow("Capacity", "52 Students"),
                _infoRow("Model", "Ashok Leyland"),
                _infoRow("Fuel Type", "Diesel"),
              ]),

              const SizedBox(height: 16),

              /// REGISTRATION DETAILS
              _sectionTitle("Registration Details"),
              _infoCard([
                _infoRow("Registration No", numberPlate),
                _infoRow("Insurance", "Valid"),
                _infoRow("Insurance Expiry", "15 Dec 2027"),
                _infoRow("Fitness Expiry", "20 Sep 2028"),
                _infoRow("Permit", "Valid"),
              ]),

              const SizedBox(height: 16),

              /// ROUTE DETAILS
              _sectionTitle("Route Details"),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Morning Route",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text("• Main Bus Stand"),
                    Text("• Town Junction"),
                    Text("• Medical College"),
                    Text("• Railway Station"),
                    Text("• School Campus"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// INFO CARD
  Widget _infoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  /// INFO ROW
  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ACTION BUTTON
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            color: Colors.indigo,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}