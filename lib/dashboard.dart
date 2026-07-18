import 'package:day9appui/buslistpage.dart';
import 'package:day9appui/driverslistpage.dart';
import 'package:day9appui/facultylistpage.dart';
import 'package:day9appui/profilepage.dart';
import 'package:day9appui/studentlistpage.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      backgroundColor: const Color(0xffF5F7FA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _overviewCard(),
            const SizedBox(height: 16),
            _gridCards(), 
            const SizedBox(height: 16),
            _busStatusSection(),
            const SizedBox(height: 16),
            _manageSection(),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  //================ APP BAR =================

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xff0D2B5B),
      elevation: 0,
      titleSpacing: 10,
      title: const Row(
        children: [
          Icon(Icons.directions_bus, color: Colors.white),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "College Bus",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Admin Dashboard",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
      ],
    );
  }

  //================ OVERVIEW CARD =================

  Widget _overviewCard() {
    return Container(
      height: 160,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              "https://cdn.create.vista.com/api/media/small/32068725/stock-vector-city-travel-by-bus",
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "TODAY OVERVIEW",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Active Buses",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "18",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "+2 from yesterday",
                  style: TextStyle(
                    color: Color(0xFFB9F6CA),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //================ ✅ ADDED GRID FUNCTION =================

  Widget _gridCards() {
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    childAspectRatio: 1.3,
    children: [

      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const StudentsListPage(),
            ),
          );
        },
        child: _card(
          "Students",
          "1240",
          Icons.group,
          Colors.blue,
          "View all students",
        ),
      ),

      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FacultyListPage(),
            ),
          );
        },
        child: _card(
          "Faculty",
          "85",
          Icons.school,
          Colors.purple,
          "View all faculty",
        ),
      ),

      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const DriverListPage(),
            ),
          );
        },
        child: _card(
          "Drivers",
          "32",
          Icons.badge,
          Colors.green,
          "View all drivers",
        ),
      ),

      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const BusListPage(),
            ),
          );
        },
        child: _card(
          "Buses",
          "20",
          Icons.directions_bus,
          Colors.indigo,
          "View all buses",
        ),
      ),
    ],
  );
}

  //================ CARD =================

  Widget _card(
    String title,
    String value,
    IconData icon,
    Color color,
    String actionText,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔝 TOP ROW (ICON + TEXT)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// ICON CIRCLE
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(0.12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),

              const SizedBox(width: 12),

              /// TITLE + VALUE
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          /// 🔽 BOTTOM ROW (ACTION)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                actionText,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blue.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Colors.black45,
              ),
            ],
          ),
        ],
      ),
    );
  }
  //================ BUS STATUS =================

  Widget _busStatusSection() {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Bus Status",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            InkWell(
              onTap: () {
                // Navigate to all buses page
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    "View All",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            _busTile("Bus 01", "Running", Colors.green),
            _busTile("Bus 02", "Not Running", Colors.red),
            _busTile("Bus 03", "Running", Colors.green),
          ],
        ),
      ),
    ],
  );
}

  Widget _busTile(String bus, String status, Color color) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE8F0FE),
        child: Icon(Icons.directions_bus, color: Colors.blue),
      ),
      title: Text(bus, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: const Text("Route : City → College"),
      trailing: Chip(
        label: Text(status),
        backgroundColor: color.withOpacity(.15),
        labelStyle: TextStyle(color: color),
      ),
    );
  }

  //================ MANAGE =================

  Widget _manageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Manage System",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _manageButton(Icons.person_add, "Student"),
            _manageButton(Icons.school, "Faculty"),
            _manageButton(Icons.badge, "Driver"),
            _manageButton(Icons.directions_bus, "Bus"),
          ],
        ),
      ],
    );
  }

  Widget _manageButton(IconData icon, String text) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.blue.shade50,
          child: Icon(icon, color: Colors.blue),
        ),
        const SizedBox(height: 6),
        Text(text),
      ],
    );
  }

  //================ BOTTOM NAV =================

 Widget _bottomNav() {
  return BottomNavigationBar(
    currentIndex: _currentIndex,
    onTap: (index) {
      if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AdminProfilePage() ,
          ),
        );
      } else {
        setState(() {
          _currentIndex = index;
        });
      }
    },
    selectedItemColor: Colors.blue,
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: "Dashboard",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.campaign),
        label: "Announcements",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: "Profile",
      ),
    ],
  );
}}