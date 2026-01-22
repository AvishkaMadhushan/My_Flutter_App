import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController hotelNameCtrl = TextEditingController();
  final TextEditingController hotelAddressCtrl = TextEditingController();
  final TextEditingController bookingNumberCtrl = TextEditingController();
  final TextEditingController personNameCtrl = TextEditingController();
  final TextEditingController nicCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();

  // Date Picker
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      dateCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hotel Booking"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              _buildTextField(
                controller: hotelNameCtrl,
                label: "Hotel Name",
                icon: Icons.hotel,
              ),

              _buildTextField(
                controller: hotelAddressCtrl,
                label: "Hotel Address",
                icon: Icons.location_on,
              ),

              _buildTextField(
                controller: bookingNumberCtrl,
                label: "Booking Number",
                icon: Icons.confirmation_number,
              ),

              _buildTextField(
                controller: personNameCtrl,
                label: "Booking Person Name",
                icon: Icons.person,
              ),

              _buildTextField(
                controller: nicCtrl,
                label: "NIC / ID Number",
                icon: Icons.badge,
              ),

              _buildDateField(),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _submitForm,
                  child: const Text(
                    "CONFIRM BOOKING",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- HELPERS ----------------

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: (value) =>
            value == null || value.isEmpty ? "Required field" : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: dateCtrl,
        readOnly: true,
        onTap: _pickDate,
        validator: (value) =>
            value == null || value.isEmpty ? "Select date" : null,
        decoration: InputDecoration(
          labelText: "Booking Date",
          prefixIcon: const Icon(Icons.calendar_today),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {

      // Collect data
      final bookingData = {
        "hotelName": hotelNameCtrl.text,
        "hotelAddress": hotelAddressCtrl.text,
        "bookingNumber": bookingNumberCtrl.text,
        "bookingPersonName": personNameCtrl.text,
        "nic": nicCtrl.text,
        "bookingDate": dateCtrl.text,
      };

      debugPrint("BOOKING DATA => $bookingData");

      // Later: send to Spring Boot API
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Booking submitted successfully")),
      );
    }
  }
}
