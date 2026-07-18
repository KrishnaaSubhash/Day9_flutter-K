import 'package:flutter/material.dart';

class AdminProfilePage extends StatelessWidget {
  const AdminProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Admin Profile",
          style: TextStyle(color: Colors.black),
        ),
        leading: const BackButton(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// PROFILE CARD
            Container(
              padding: const EdgeInsets.all(18),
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
                      "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
                    ),
                  ),

                  const SizedBox(width: 20),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          "John Mathew",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "ADM001",
                          style: TextStyle(
                            color: Colors.indigo,
                            fontSize: 15,
                          ),
                        ),

                        SizedBox(height: 8),

                        Chip(
                          label: Text("Administrator"),
                          backgroundColor: Color(0xFFE8F5E9),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "School Management System",
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// QUICK ACTIONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _ActionButton(
                  icon: Icons.edit,
                  label: "Edit",
                ),
                _ActionButton(
                  icon: Icons.lock,
                  label: "Password",
                ),
                _ActionButton(
                  icon: Icons.notifications,
                  label: "Alerts",
                ),
                _ActionButton(
                  icon: Icons.settings,
                  label: "Settings",
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle("Personal Information"),

            _infoCard([
              _infoRow("Full Name", "John Mathew"),
              _infoRow("Admin ID", "ADM001"),
              _infoRow("Gender", "Male"),
              _infoRow("Date of Birth", "15 Aug 1988"),
              _infoRow("Email", "admin@school.com"),
              _infoRow("Phone", "+91 98765 43210"),
              _infoRow("Address", "Kochi, Kerala"),
            ]),

            const SizedBox(height: 20),

            _sectionTitle("Professional Information"),

            _infoCard([
              _infoRow("Role", "System Administrator"),
              _infoRow("Department", "Administration"),
              _infoRow("Experience", "10 Years"),
              _infoRow("Joining Date", "12 June 2016"),
              _infoRow("Qualification", "MBA"),
            ]),

            const SizedBox(height: 20),

            _sectionTitle("Account Settings"),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: const [

                  ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text("Edit Profile"),
                    trailing: Icon(Icons.chevron_right),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(Icons.lock_outline),
                    title: Text("Change Password"),
                    trailing: Icon(Icons.chevron_right),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(Icons.notifications_none),
                    title: Text("Notification Settings"),
                    trailing: Icon(Icons.chevron_right),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(Icons.logout,color: Colors.red),
                    title: Text(
                      "Logout",
                      style: TextStyle(color: Colors.red),
                    ),
                    trailing: Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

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

  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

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
          height: 55,
          width: 55,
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