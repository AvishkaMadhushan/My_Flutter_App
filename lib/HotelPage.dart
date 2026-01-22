// import 'package:flutter/material.dart';

// class HotelPage extends StatelessWidget {
//   const HotelPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9F5F2),
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Section
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
//               decoration: const BoxDecoration(
//                 color: Color(0xFF8E24AA), // Purple gradient tone
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(40),
//                   bottomRight: Radius.circular(40),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Book Your Hotel",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.person_outline,
//                       color: Colors.white,
//                       size: 30,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Favorites List
//             Expanded(
//               child: ListView.builder(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 itemCount: 5,
//                 itemBuilder: (context, index) {
//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 15),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 6,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: ListTile(
//                       contentPadding: const EdgeInsets.all(15),
//                       leading: Container(
//                         height: 55,
//                         width: 55,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF5E9E0),
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: const Icon(
//                           Icons.apartment,
//                           color: Color(0xFFB9825C),
//                           size: 35,
//                         ),
//                       ),
//                       title: const Text(
//                         "Hotel Name",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       subtitle: const Text(
//                         "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do",
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(fontSize: 13, color: Colors.grey),
//                       ),
//                       trailing: const Icon(
//                         Icons.star,
//                         color: Colors.amber,
//                         size: 28,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'HotelDetailPage.dart';

class HotelPage extends StatelessWidget {
  const HotelPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ----------- HOTEL LIST DATA -----------
    final List<Map<String, dynamic>> hotels = [
      {
        "name": "Golden Palm Resort",
        "price": 150.0,
        "description": "Beautiful beach view resort with luxury rooms.",
        "image": "assets/hotel1.jpg",
        "lat": 6.9271,    // Colombo example
        "lng": 79.8612,
      },
      {
        "name": "Hilltop Paradise",
        "price": 200.0,
        "description": "Located in the mountains with amazing scenery.",
        "image": "assets/hotel2.jpg",
        "lat": 7.2906,    // Kandy
        "lng": 80.6337,
      },
      {
        "name": "City Light Hotel",
        "price": 120.0,
        "description": "Perfect for business travelers and city explorers.",
        "image": "assets/hotel3.jpg",
        "lat": 6.0535,    // Galle
        "lng": 80.2210,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F5F2),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- HEADER ----------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xFF8E24AA),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Book Your Hotel",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_outline,
                        color: Colors.white, size: 30),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- HOTEL LIST ----------------
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  final hotel = hotels[index];

                  return GestureDetector(
                    onTap: () {
                      // ------------ NAVIGATE TO HOTEL DETAIL PAGE ------------
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HotelDetailPage(
                            hotelName: hotel["name"],
                            price: hotel["price"],
                            description: hotel["description"],
                            image: hotel["image"],
                            lat: hotel["lat"],
                            lng: hotel["lng"],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: SizedBox(
                            height: 55,
                            width: 55,
                            child: Image.asset(
                              hotel["image"],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey.shade200,
                                  child: const Icon(Icons.apartment,
                                      color: Color(0xFFB9825C), size: 32),
                                );
                              },
                            ),
                          ),
                        ),
                        title: Text(
                          hotel["name"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          hotel["description"],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 28,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
