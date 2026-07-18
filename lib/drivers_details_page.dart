import 'package:flutter/material.dart';

class DriverDetailsPage extends StatelessWidget {
  final String name;
  final String driverId;
  final String vehicleNo;
  final bool active;

  const DriverDetailsPage({
    super.key,
    required this.name,
    required this.driverId,
    required this.vehicleNo,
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
        toolbarHeight: 60,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Driver Details",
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
                    const CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://cdn-icons-png.flaticon.com/512/4140/4140048.png",
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            driverId,
                            style: const TextStyle(
                              color: Colors.indigo,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Chip(
                            label: Text(active ? "Active" : "Inactive"),
                            backgroundColor: active
                                ? const Color(0xFFE8F5E9)
                                : const Color(0xFFFFEBEE),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Vehicle : $vehicleNo",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 4),

                          const Text(
                            "Joined : 15 Jul 2021",
                            style: TextStyle(color: Colors.black54),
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
                  _ActionButton(icon: Icons.call, label: "Call"),
                  _ActionButton(icon: Icons.email, label: "Email"),
                  _ActionButton(
                      icon: Icons.location_on, label: "Location"),
                  _ActionButton(
                      icon: Icons.directions_bus, label: "Bus"),
                ],
              ),

              const SizedBox(height: 20),

              /// PERSONAL INFORMATION
              _sectionTitle("Personal Information"),
              _infoCard([
                _infoRow("Driver Name", name),
                _infoRow("Driver ID", driverId),
                _infoRow("Date of Birth", "18 Aug 1988"),
                _infoRow("Gender", "Male"),
                _infoRow("Phone", "+91 98765 43210"),
                _infoRow("Email", "driver@gmail.com"),
                _infoRow("Address", "Kochi, Kerala"),
              ]),

              const SizedBox(height: 16),

              /// EMPLOYMENT DETAILS
              _sectionTitle("Employment Details"),
              _infoCard([
                _infoRow("Designation", "School Bus Driver"),
                _infoRow("Experience", "10 Years"),
                _infoRow("Joining Date", "15 Jul 2021"),
                _infoRow("License No", "KL-072021123456"),
                _infoRow("License Expiry", "20 Dec 2030"),
              ]),

              const SizedBox(height: 16),

              /// VEHICLE INFORMATION
              _sectionTitle("Vehicle Information"),
              _infoCard([
                _infoRow("Vehicle Number", vehicleNo),
                _infoRow("Vehicle Type", "School Bus"),
                _infoRow("Route", "Route 5"),
                _infoRow("Capacity", "52 Students"),
                _infoRow("Shift", "Morning"),
              ]),

              const SizedBox(height: 16),

              /// ASSIGNED STOPS
              _sectionTitle("Assigned Stops"),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Main Bus Stand",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 4),
                    Text("Town Junction"),
                    Text("Medical College"),
                    Text("School Campus"),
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

  /// CARD WRAPPER
  Widget _infoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: children),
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
            style: const TextStyle(color: Colors.grey),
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
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}