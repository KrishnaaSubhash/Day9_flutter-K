import 'package:day9appui/s_detailpage.dart';
import 'package:flutter/material.dart';

class StudentsListPage extends StatelessWidget {
  const StudentsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      /// 🔷 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: const [
            SizedBox(width: 8),
            Icon(Icons.directions_bus, color: Colors.blue),
            SizedBox(width: 8),
            Text("College Bus", style: TextStyle(color: Colors.black)),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.black),
                onPressed: () {},
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      /// 🔷 BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🔷 HEADER CARD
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
                        "Students",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "View and manage all students",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  TextButton(onPressed: () {}, child: const Text("View All")),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// 🔍 SEARCH BAR
            TextField(
              decoration: InputDecoration(
                hintText: "Search students by name or ID...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 📊 STATS
            Row(
              children: [
                _statCard("Total", "1,248", Colors.blue),
                const SizedBox(width: 10),
                _statCard("Active", "1,198", Colors.green),
                const SizedBox(width: 10),
                _statCard("Inactive", "50", Colors.red),
              ],
            ),

            const SizedBox(height: 16),

            /// 📋 STUDENT LIST
            Expanded(
              child: ListView(
                children: const [
                  StudentTile(
                    name: "Rishikesh Subhash",
                    id: "MCE24CS110",
                    dept: "Computer Science",
                    active: true,
                  ),
                  StudentTile(
                    name: "Kalyani S Thampi",
                    id: "MCE24CS117",
                    dept: "Information Technology",
                    active: true,
                  ),
                  StudentTile(
                    name: "Rahul Saburaj",
                    id: "MCE24CS103",
                    dept: "Electronics",
                    active: true,
                  ),
                  StudentTile(
                    name: "Nivedhya Suresh",
                    id: "MCE24CS119",
                    dept: "Computer Science",
                    active: true,
                  ),
                  StudentTile(
                    name: "Rahul Manoj",
                    id: "MCE24CS100",
                    dept: "Mechanical",
                    active: true,
                  ),
                  StudentTile(
                    name: "Priya S",
                    id: "MCE24CS106",
                    dept: "Civil",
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

  /// 🔷 STAT CARD
  Widget _statCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔷 STUDENT TILE (SEPARATE CLASS - CORRECT)
class StudentTile extends StatelessWidget {
  final String name;
  final String id;
  final String dept;
  final bool active;

  const StudentTile({
    super.key,
    required this.name,
    required this.id,
    required this.dept,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: const Icon(Icons.person, color: Colors.blue),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$id • $dept"),
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => StudentDetailsPage(
        name: name,
        id: id,
        dept: dept,
        active: active,
      ),
    ),
  );
},
        /// 🔥 STATUS + ARROW
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
      ),
    );
  }
}