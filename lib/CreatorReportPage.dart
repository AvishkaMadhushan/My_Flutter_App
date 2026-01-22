import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_flutter_app/ReportPage.dart';
import 'package:my_flutter_app/services/api_service.dart';
import 'HotelPage.dart';
import 'main.dart';
import 'homePage.dart';

class CreatorReportPage extends StatefulWidget {
  const CreatorReportPage({super.key});

  @override
  State<CreatorReportPage> createState() => _CreatorReportPageState();
}

class _CreatorReportPageState extends State<CreatorReportPage> {
  late Future<List<dynamic>> debtorFuture;

  final NumberFormat numberFormat = NumberFormat('#,##0.00');

  /// 🔹 Time period selection
  int selectedPeriodType = 1; // default 0-30 days
  final Map<String, int> periods = {
    '0 - 30 Days': 1,
    '31 - 60 Days': 2,
    '61 - 90 Days': 3,
    'Above 90 Days': 4,
  };

  @override
  void initState() {
    super.initState();
    _loadDebtorData();
  }

  void _loadDebtorData() {
    debtorFuture = ApiService.getCreditorOutstanding(selectedPeriodType);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf7f5),

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 200, 160, 70),
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text(
              "Logout",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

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
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            // ----------------- MAIN HEADING -----------------
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text(
                "Go to Dashboard",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ExplorePage()),
                );
              },
            ),

            // ----------------- REPORT HEADING -----------------
            ListTile(
              leading: const Icon(Icons.summarize, color: Colors.amber),
              title: const Text(
                "Report",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // ----------------- REPORT SUB-ITEMS -----------------
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.arrow_right),
                    title: const Text(
                      "Debtor Outstanding report",
                      style: TextStyle(fontSize: 14),
                    ),
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const Reportpage()),
                      );
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.arrow_right),
                    title: const Text(
                      "Creditor Outstanding report",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            // ----------------- OTHER MAIN HEADINGS -----------------
            // ListTile(
            //   leading: const Icon(Icons.settings),
            //   title: const Text(
            //     "Settings",
            //     style: TextStyle(fontWeight: FontWeight.bold),
            //   ),
            //   onTap: () {},
            // ),
          ],
        ),
      ),

      /// 🔹 BODY
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Creditor Outstanding Report",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              /// 🔹 Time Period Combo Box
              Row(
                children: [
                  const Text(
                    "Time Period : ",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: periods.keys.firstWhere(
                      (k) => periods[k] == selectedPeriodType,
                    ),
                    items: periods.keys
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedPeriodType = periods[value]!;
                          _loadDebtorData(); // reload table for selected period
                        });
                      }
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              _buildRevenueTable(),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 TABLE
  Widget _buildRevenueTable() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
        ],
      ),
      child: FutureBuilder<List<dynamic>>(
        future: debtorFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data"));
          }

          final data = snapshot.data!;
          double totalAmount = 0;
          for (var row in data) {
            totalAmount += (row['amount'] ?? 0).toDouble();
          }

          return Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FlexColumnWidth(1.3),
              1: FlexColumnWidth(2.3),
              2: FlexColumnWidth(1.8),
            },
            children: [
              /// 🔹 HEADER
              TableRow(
                decoration: BoxDecoration(color: Colors.amber.shade100),
                children: const [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Date",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Creditor Name",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Amount",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),

              /// 🔹 DATA ROWS
              ...data.map((row) {
                final amount = (row['amount'] ?? 0).toDouble();
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        row['date'].toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        row['creditorName'].toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          numberFormat.format(amount),
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                  ],
                );
              }),

              /// 🔹 TOTAL
              TableRow(
                decoration: BoxDecoration(color: Colors.grey.shade200),
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "TOTAL",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.all(10), child: Text("")),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        numberFormat.format(totalAmount),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
