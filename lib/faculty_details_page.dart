import 'package:flutter/material.dart';

class FacultyDetailsPage extends StatelessWidget {
  final String name;
  final String id;
  final String dept;
  final bool active;

  const FacultyDetailsPage({
    super.key,
    required this.name,
    required this.id,
    required this.dept,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      /// 🔷 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 60,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Faculty Details",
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

              /// 🔷 PROFILE CARD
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
                        "https://cdn-icons-png.flaticon.com/512/3135/3135789.png",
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
                            id,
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
                            dept,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 4),

                          const Text(
                            "Joined: 10 Jun 2020",
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// 🔷 ACTION BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _ActionButton(icon: Icons.call, label: "Call"),
                  _ActionButton(icon: Icons.email, label: "Email"),
                  _ActionButton(icon: Icons.location_on, label: "Address"),
                  _ActionButton(icon: Icons.school, label: "Classes"),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔷 PERSONAL INFO
              _sectionTitle("Personal Information"),
              _infoCard([
                _infoRow("Full Name", name),
                _infoRow("Faculty ID", id),
                _infoRow("Date of Birth", "05 Mar 1985"),
                _infoRow("Gender", "Male"),
                _infoRow("Email", "faculty@gmail.com"),
                _infoRow("Phone", "+91 98765 12345"),
                _infoRow("Address", "Kerala"),
              ]),

              const SizedBox(height: 16),

              /// 🔷 PROFESSIONAL INFO
              _sectionTitle("Professional Information"),
              _infoCard([
                _infoRow("Department", dept),
                _infoRow("Designation", "Assistant Professor"),
                _infoRow("Experience", "8 Years"),
                _infoRow("Qualification", "M.Tech"),
                _infoRow("Joining Date", "10 Jun 2020"),
              ]),

              const SizedBox(height: 16),

              /// 🔷 SUBJECT INFO
              _sectionTitle("Subjects Handling"),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Data Structures",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 4),
                    Text("Operating Systems"),
                    Text("Database Management Systems"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔷 SECTION TITLE
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  /// 🔷 CARD WRAPPER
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

  /// 🔷 ROW ITEM
  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔷 ACTION BUTTON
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
          child: Icon(icon, color: Colors.indigo),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}