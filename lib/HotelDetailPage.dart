// lib/hotel_detail_page.dart
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HotelDetailPage extends StatefulWidget {
  final String hotelName;
  final double price;
  final String description;
  final String image; // asset path (e.g. "assets/hotel1.jpg")
  final double lat;
  final double lng;

  const HotelDetailPage({
    super.key,
    required this.hotelName,
    required this.price,
    required this.description,
    required this.image,
    required this.lat,
    required this.lng,
  });

  @override
  State<HotelDetailPage> createState() => _HotelDetailPageState();
}

class _HotelDetailPageState extends State<HotelDetailPage> {
  GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    final LatLng hotelLocation = LatLng(widget.lat, widget.lng);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ---------------------- TOP IMAGE + MAP SECTION ----------------------
          // Image (if available) stacked over map with rounded corners
          Stack(
            children: [
              // Google map clipped with rounded corners
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                child: SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: hotelLocation,
                      zoom: 14,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('hotel_marker'),
                        position: hotelLocation,
                        infoWindow: InfoWindow(title: widget.hotelName),
                      ),
                    },
                    onMapCreated: (controller) {
                      _mapController = controller;
                    },
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                  ),
                ),
              ),

              // Top-left back button
              Positioned(
                top: 28,
                left: 12,
                child: Material(
                  color: Colors.white.withOpacity(0.9),
                  shape: const CircleBorder(),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              // Optional small image overlay at top-left of map (if you want)
              if (widget.image.isNotEmpty) ...[
                Positioned(
                  top: 220,
                  left: 20,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 120,
                      height: 80,
                      color: Colors.grey.shade200,
                      child: Image.asset(
                        widget.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(child: Icon(Icons.image_not_supported));
                        },
                      ),
                    ),
                  ),
                ),
              ],

              // Center pin + Hotel name label (visually above map)
              Positioned(
                top: 110,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Container(
                      height: 62,
                      width: 62,
                      decoration: const BoxDecoration(
                        color: Colors.purple,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.location_pin, color: Colors.white, size: 34),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                      ),
                      child: Text(
                        widget.hotelName,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ------- Small drag bar -------
          Container(
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          const SizedBox(height: 18),

          // ---------------------- HOTEL DETAILS ----------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                // Name & short description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.hotelName,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.description,
                        style: const TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                // Price
                Text(
                  "\$${widget.price.toInt()}",
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // ---------------------- ABOUT SECTION ----------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("About", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  widget.description,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 18),

                // Actions row: Directions / Book
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.directions),
                        label: const Text("Open in Maps"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          // open external maps app with geo: lat,lng
                          final url = Uri.parse('geo:${widget.lat},${widget.lng}?q=${Uri.encodeComponent(widget.hotelName)}');
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Book Now"),
                      onPressed: () {
                        // handle booking action
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
