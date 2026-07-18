import 'package:flutter/material.dart';
import 'bus_details_page.dart';

class BusListPage extends StatelessWidget {
  const BusListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: const Row(
          children: [
            SizedBox(width: 8),
            Icon(Icons.directions_bus, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              "Buses",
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bus List",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "View and manage buses",
                        style: TextStyle(color: Colors.grey),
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
                hintText: "Search buses...",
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

            /// BUS LIST
            Expanded(
              child: ListView(
               children: const [
  BusTile(
    busNo: "Bus 1",
    numberPlate: "KL 07 AB 1234",
    route: "Kochi - Aluva",
    driverName: "Rajesh Kumar",
    active: true,
  ),
  BusTile(
    busNo: "Bus 2",
    numberPlate: "KL 07 CD 5678",
    route: "Kakkanad",
    driverName: "Anil Kumar",
    active: true,
  ),
  BusTile(
    busNo: "Bus 3",
    numberPlate: "KL 07 EF 9876",
    route: "Thrippunithura",
    driverName: "Suresh Babu",
    active: false,
  ),
  BusTile(
    busNo: "Bus 4",
    numberPlate: "KL 07 GH 2244",
    route: "Edappally",
    driverName: "Manoj Kumar",
    active: true,
  ),
  BusTile(
    busNo: "Bus 5",
    numberPlate: "KL 07 IJ 8899",
    route: "Palarivattom",
    driverName: "Ramesh Das",
    active: true,
  ),
  BusTile(
    busNo: "Bus 6",
    numberPlate: "KL 07 KL 5566",
    route: "Kaloor",
    driverName: "Ajith Kumar",
    active: false,
  ),
  BusTile(
    busNo: "Bus 7",
    numberPlate: "KL 07 MN 1122",
    route: "Fort Kochi",
    driverName: "Vijay Kumar",
    active: true,
  ),
  BusTile(
    busNo: "Bus 8",
    numberPlate: "KL 07 OP 3344",
    route: "Vyttila",
    driverName: "Prakash",
    active: true,
  ),
  BusTile(
    busNo: "Bus 9",
    numberPlate: "KL 07 QR 7788",
    route: "Angamaly",
    driverName: "Biju Thomas",
    active: false,
  ),
  BusTile(
    busNo: "Bus 10",
    numberPlate: "KL 07 ST 4455",
    route: "Perumbavoor",
    driverName: "Hari Krishnan",
    active: true,
  ),
  BusTile(
    busNo: "Bus 11",
    numberPlate: "KL 07 UV 8890",
    route: "Muvattupuzha",
    driverName: "Santhosh",
    active: true,
  ),
  BusTile(
    busNo: "Bus 12",
    numberPlate: "KL 07 WX 9911",
    route: "Piravom",
    driverName: "Arun Kumar",
    active: false,
  ),
  BusTile(
    busNo: "Bus 13",
    numberPlate: "KL 07 YZ 2233",
    route: "North Paravur",
    driverName: "Shyam Mohan",
    active: true,
  ),
  BusTile(
    busNo: "Bus 14",
    numberPlate: "KL 07 AA 5544",
    route: "Cherthala",
    driverName: "Dinesh Kumar",
    active: true,
  ),
  BusTile(
    busNo: "Bus 15",
    numberPlate: "KL 07 BB 7766",
    route: "Tripunithura",
    driverName: "Nikhil Raj",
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

class BusTile extends StatelessWidget {
  final String busNo;
  final String numberPlate;
  final String route;
  final String driverName;
  final bool active;

  const BusTile({
    super.key,
    required this.busNo,
    required this.numberPlate,
    required this.route,
    required this.driverName,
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
            Icons.directions_bus,
            color: Colors.orange,
          ),
        ),

        title: Text(
          busNo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text("$route • $driverName"),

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

        onTap: () {
         Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => BusDetailsPage(
      busNo: busNo,
      numberPlate: numberPlate,
      route: route,
      driverName: driverName,
      active: active,
    ),
  ),
);
        },
      ),
    );
  }
}