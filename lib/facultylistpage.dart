import 'package:flutter/material.dart';
import 'faculty_details_page.dart';

class FacultyListPage extends StatelessWidget {
  const FacultyListPage({super.key});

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
            Icon(Icons.school, color: Colors.blue),
            SizedBox(width: 8),
            Text("Faculty", style: TextStyle(color: Colors.black)),
          ],
        ),
      ),

      /// 🔷 BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔷 HEADER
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
                        "Faculty Members",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "View and manage faculty",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  TextButton(
                      onPressed: () {},
                      child: const Text("View All")),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// 🔍 SEARCH
            TextField(
              decoration: InputDecoration(
                hintText: "Search faculty...",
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

          
            Expanded(
              child: ListView(
                children: const [
                  FacultyTile(
                    name: "Dr.Anusha B",
                    id: "FAC001",
                    dept: "Computer Science",
                    active: true,
                  ),
                  FacultyTile(
                    name: "Mrs.Revathy",
                    id: "FAC002",
                    dept: "Electronics",
                    active: true,
                  ),
                  FacultyTile(
                    name: "Mrs.Noel.A",
                    id: "FAC003",
                    dept: "Mechanical",
                    active: false,
                  ),
                  FacultyTile(
                    name: "Prof. Sindhu Chandrasheghar",
                    id: "FAC004",
                    dept: "Civil",
                    active: true,
                  ),
                  FacultyTile(
                    name: "Mrs. Ansu Bertin",
                    id: "FAC005",
                    dept: "IT",
                    active: true,
                  ),
                  FacultyTile(
                    name: "Dr.Krishna Subhash",
                    id: "FAC006",
                    dept: "Mathematics",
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

/// 🔷 FACULTY TILE
class FacultyTile extends StatelessWidget {
  final String name;
  final String id;
  final String dept;
  final bool active;

  const FacultyTile({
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.orange.shade100,
          child: const Icon(Icons.person, color: Colors.orange),
        ),

        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text("$id • $dept"),

        /// 🔥 NAVIGATION
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FacultyDetailsPage(
                name: name,
                id: id,
                dept: dept,
                active: active,
              ),
            ),
          );
        },

        /// 🔷 STATUS + ARROW
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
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