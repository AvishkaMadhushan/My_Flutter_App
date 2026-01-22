// import 'package:flutter/material.dart';

// class MenuBarPage extends StatelessWidget {
//   const MenuBarPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 223, 203, 84),

//         // MENU ICON LEFT SIDE
//         leading: IconButton(
//           icon: const Icon(Icons.menu, color: Colors.black),
//           onPressed: () {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text("Menu button clicked")),
//             );
//           },
//         ),

//         // LOGOUT BUTTON RIGHT SIDE
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pushReplacementNamed(context, "/"),
//             child: const Text(
//               "Logout",
//               style: TextStyle(color: Color.fromARGB(255, 39, 44, 1)),
//             ),
//           )
//         ],
//       ),

//       // BOTTOM NAVIGATION BAR
//       bottomNavigationBar: BottomNavigationBar(
//         selectedItemColor: Colors.deepPurple,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.calendar_month), label: "Reservations"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.dashboard), label: "Dashboard"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.notifications), label: "Notifications"),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class MenuBarPage extends StatefulWidget {
//   const MenuBarPage({super.key});

//   @override
//   State<MenuBarPage> createState() => _MenuBarPageState();
// }

// class _MenuBarPageState extends State<MenuBarPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // ---------------- APP BAR ----------------
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 223, 203, 84),

//         // Drawer Icon FIXED
//         leading: Builder(
//           builder: (context) {
//             return IconButton(
//               icon: const Icon(Icons.menu, color: Colors.black),
//               onPressed: () {
//                 Scaffold.of(context).openDrawer();   // <--- Works 100%
//               },
//             );
//           },
//         ),

//         actions: [
//           TextButton(
//             onPressed: () {},
//             child: const Text("Logout", style: TextStyle(color: Colors.black)),
//           ),
//         ],
//       ),

//       // ---------------- DRAWER ----------------
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             DrawerHeader(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Color.fromARGB(255, 230, 200, 120),
//                     Color.fromARGB(255, 200, 160, 70),
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Icon(Icons.apartment, size: 60, color: Colors.white),
//                   SizedBox(height: 10),
//                   Text(
//                     "ITES Hotel (Pvt) Ltd",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     "Report Allocations",
//                     style: TextStyle(color: Colors.white70, fontSize: 14),
//                   ),
//                 ],
//               ),
//             ),

//             drawerItem(Icons.home, "Go to Dashboard"),
//             drawerItem(Icons.login, "View Arrivals", highlight: true),
//             drawerItem(Icons.verified, "View Guaranteed"),
//             drawerItem(Icons.visibility, "View Tentatives"),
//             drawerItem(Icons.flight_land, "View Departures"),
//             drawerItem(Icons.star, "View VIP Guests"),
//             drawerItem(Icons.meeting_room, "View Occupied Rooms"),
//             drawerItem(Icons.build, "View Out Of Orders"),
//             drawerItem(Icons.summarize, "Revenue Summary"),
//           ],
//         ),
//       ),

//       // ---------------- BOTTOM NAV ----------------
//       bottomNavigationBar: BottomNavigationBar(
//         selectedItemColor: Colors.deepPurple,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_month),
//             label: "Reservations",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.dashboard),
//             label: "Dashboard",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.notifications),
//             label: "Notifications",
//           ),
//         ],
//       ),
//     );
//   }

//   // drawer item widget
//   Widget drawerItem(IconData icon, String text, {bool highlight = false}) {
//     return Container(
//       color: highlight
//           ? const Color.fromARGB(255, 240, 240, 240)
//           : Colors.transparent,
//       child: ListTile(
//         leading: Icon(icon, color: Colors.black54),
//         title: Text(
//           text,
//           style: TextStyle(
//             fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
//             color: Colors.black87,
//           ),
//         ),
//         onTap: () {
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'homePage.dart';  // <<< Navigate here (ExplorePage)

class MenuBarPage extends StatefulWidget {
  const MenuBarPage({super.key});

  @override
  State<MenuBarPage> createState() => _MenuBarPageState();
}

class _MenuBarPageState extends State<MenuBarPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 223, 203, 84),

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                Scaffold.of(context).openDrawer(); // Drawer opening works
              },
            );
          },
        ),

        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("Logout", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),

      // ---------------- DRAWER ----------------
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 230, 200, 120),
                    Color.fromARGB(255, 200, 160, 70),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.apartment, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "ITES Hotel (Pvt) Ltd",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Report Allocations",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            // -------- Navigate to HOME PAGE --------
            drawerItem(
              Icons.home,
              "Go to Dashboard",
              onTap: () {
                Navigator.pop(context); // close drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ExplorePage(),  // <<< Navigate to homePage.dart
                  ),
                );
              },
            ),

            drawerItem(Icons.login, "View Arrivals", highlight: true),
            drawerItem(Icons.verified, "View Guaranteed"),
            drawerItem(Icons.visibility, "View Tentatives"),
            drawerItem(Icons.flight_land, "View Departures"),
            drawerItem(Icons.star, "View VIP Guests"),
            drawerItem(Icons.meeting_room, "View Occupied Rooms"),
            drawerItem(Icons.build, "View Out Of Orders"),
            drawerItem(Icons.summarize, "Revenue Summary"),
          ],
        ),
      ),

      // ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Reservations",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notifications",
          ),
        ],
      ),
    );
  }

  // drawer item widget
  Widget drawerItem(IconData icon, String text,
      {bool highlight = false, VoidCallback? onTap}) {
    return Container(
      color: highlight
          ? const Color.fromARGB(255, 240, 240, 240)
          : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: Colors.black54),
        title: Text(
          text,
          style: TextStyle(
            fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
            color: Colors.black87,
          ),
        ),
        onTap: onTap ??
            () {
              Navigator.pop(context);
            },
      ),
    );
  }
}

