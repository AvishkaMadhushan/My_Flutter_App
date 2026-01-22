import 'package:flutter/material.dart';
import 'package:my_flutter_app/CreatorReportPage.dart';
import 'package:my_flutter_app/ReportPage.dart';
import 'package:my_flutter_app/services/api_service.dart';
import 'HotelPage.dart';
import 'package:intl/intl.dart';
import 'main.dart';
import 'package:fl_chart/fl_chart.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  late Future<List<dynamic>> revenueFuture;
  late Future<Map<String, dynamic>> roomOccupancyFuture;
  late Future<List<dynamic>> roomSummaryFuture;
  late Future<Map<String, dynamic>> companyDataFuture;
  late Future<List<dynamic>> roomSummaryCategoryFuture;
  late Future<List<dynamic>> revenueForcastingFuture;

  DateTime selectedDate = DateTime.now();
  DateTime occupancyDate = DateTime.now();
  DateTime arrDate = DateTime.now();
  DateTime categoryMonth = DateTime.now();

  final NumberFormat numberFormat = NumberFormat('#,##0.00');

  int selectedMonth = 1; // default 0-30 days
  final Map<String, int> month = {
    'January': 1,
    'February': 2,
    'March': 3,
    'April': 4,
    'May': 5,
    'June': 6,
    'July': 7,
    'Aughust': 8,
    'September': 9,
    'Octomber': 10,
    'November': 11,
    'December': 12,
  };

  int selectedYear = 1; // default 0-30 days
  final Map<String, int> year = {'2026': 1, '2027': 2, '2028': 3, '2029': 4};

  @override
  void initState() {
    super.initState();

    selectedYear = 2026;
    selectedMonth = 1;

    _loadRevenue();
    _loadRoomOccupancy();
    _loadRoomStatus();
    _loadCompanyData();
    _loadRoomStatusCategory();
    _loadRevenueForecasting();
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  String _formatMonth(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}";
  }

  void _loadRevenue() {
    revenueFuture = ApiService.getDailyRevenueSummary(
      _formatDate(selectedDate),
    );
    setState(() {});
  }

  void _loadRoomOccupancy() {
    roomOccupancyFuture = ApiService.getRoomOccupancy(
      _formatDate(occupancyDate),
    );
    setState(() {});
  }

  void _loadRoomStatus() {
    roomSummaryFuture = ApiService.getRoomStatus(_formatDate(arrDate));
    setState(() {});
  }

  void _loadCompanyData() {
    companyDataFuture = ApiService.getCompanyDetails();
  }

  void _loadRoomStatusCategory() {
    roomSummaryFuture = ApiService.getRoomStatus(_formatMonth(categoryMonth));
    setState(() {});
  }

  void _loadRevenueForecasting() {
    revenueForcastingFuture = ApiService.getForecastedRevenue(
      selectedYear,
      selectedMonth,
    );
    setState(() {});
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      selectedDate = pickedDate;
      _loadRevenue();
    }
  }

  Future<void> _pickOccupancyDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: occupancyDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      occupancyDate = pickedDate;
      _loadRoomOccupancy();
    }
  }

  Future<void> _pickRoomStatusDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: arrDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      arrDate = pickedDate;
      _loadRoomStatus();
    }
  }

  Future<void> _pickCategoryMonth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: categoryMonth,
      firstDate: DateTime(2020),
      lastDate: DateTime(2200),
      initialDatePickerMode: DatePickerMode.year,
    );

    if (picked != null) {
      categoryMonth = DateTime(picked.year, picked.month);
      _loadRoomStatusCategory();
    }
  }

  String _monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf7f5),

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

      drawer: _buildDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder<Map<String, dynamic>>(
                future: companyDataFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Text(
                      "Loading...",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Text(
                      "Error loading company",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const Text(
                      "No Company Found",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }

                  return Text(
                    snapshot.data!['companyName'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              const Text(
                "Front Office Revenue Report",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Revenue Date",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_month),
                    label: Text(_formatDate(selectedDate)),
                    onPressed: _pickDate,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              _buildRevenueTable(),

              const SizedBox(height: 60),

              /// ================= ROOM OCCUPANCY =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Room Occupancy",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_month),
                    label: Text(_formatDate(occupancyDate)),
                    onPressed: _pickOccupancyDate,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              _buildOccupancyPie(),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Room Summary",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_month),
                    label: Text(_formatDate(arrDate)),
                    onPressed: _pickRoomStatusDate,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              _buildRoomStatusTable(),

              // const SizedBox(height: 50),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     const Text(
              //       "Room Summary Category Wise",
              //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              //     ),
              //   ],
              // ),

              // const SizedBox(height: 10),

              // OutlinedButton.icon(
              //   icon: const Icon(Icons.calendar_month),
              //   label: Text(
              //     "${_monthName(categoryMonth.month)} ${categoryMonth.year}",
              //   ),
              //   onPressed: _pickCategoryMonth,
              // ),

              // const SizedBox(height: 10),

              // _buildRoomStatusCategoryTable(),

              // const SizedBox(height: 50),

              // const Text(
              //   "Agent Performance - January",
              //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              // ),

              // const SizedBox(height: 10),

              // _buildAgentPerformanceBarChart(),
              const SizedBox(height: 40),

              const Text(
                "Forcasted Revenue",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  /// ================= YEAR DROPDOWN =================
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      value: selectedYear,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: "Year",
                        border: OutlineInputBorder(),
                        isDense: true, // 🔽 reduces height
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10, // adjust (6–12) if needed
                          horizontal: 12,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 2026, child: Text("2026")),
                        DropdownMenuItem(value: 2027, child: Text("2027")),
                        DropdownMenuItem(value: 2028, child: Text("2028")),
                        DropdownMenuItem(value: 2029, child: Text("2029")),
                      ],
                      onChanged: (int? value) {
                        if (value == null) return;
                        setState(() {
                          selectedYear = value;
                          _loadRevenueForecasting();
                        });
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// ================= MONTH DROPDOWN =================
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      value: selectedMonth,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: "Month",
                        border: OutlineInputBorder(),
                        isDense: true, // 🔽 reduces height
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 12,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 1, child: Text("January")),
                        DropdownMenuItem(value: 2, child: Text("February")),
                        DropdownMenuItem(value: 3, child: Text("March")),
                        DropdownMenuItem(value: 4, child: Text("April")),
                        DropdownMenuItem(value: 5, child: Text("May")),
                        DropdownMenuItem(value: 6, child: Text("June")),
                        DropdownMenuItem(value: 7, child: Text("July")),
                        DropdownMenuItem(value: 8, child: Text("August")),
                        DropdownMenuItem(value: 9, child: Text("September")),
                        DropdownMenuItem(value: 10, child: Text("October")),
                        DropdownMenuItem(value: 11, child: Text("November")),
                        DropdownMenuItem(value: 12, child: Text("December")),
                      ],
                      onChanged: (int? value) {
                        if (value == null) return;
                        setState(() {
                          selectedMonth = value;
                          _loadRevenueForecasting();
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildRevenueForecastingTable(),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= PIE CHART =================

  Widget _buildOccupancyPie() {
    return FutureBuilder<Map<String, dynamic>>(
      future: roomOccupancyFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snapshot.data!;

        final double occupied = (data['occupied'] ?? 0).toDouble();
        final double vacant = (data['vacant'] ?? 0).toDouble();
        final int outOfOrder = data['outOfOrderCount'] ?? 0;
        final int blockRooms = data['blockRoomsCount'] ?? 0;
        final double pieTotal = occupied + vacant;
        final total = (occupied + vacant).toInt();

        String valueWithPercentage(double value, double total) {
          if (total == 0) return "0 (0%)";
          final percent = (value / total) * 100;
          return "${value.toInt()} (${percent.toStringAsFixed(2)}%)";
        }

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 223, 213, 213),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
            ],
          ),
          child: Row(
            children: [
              /// ---------------- PIE CHART ----------------
              SizedBox(
                width: 180,
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        centerSpaceRadius: 40,
                        sectionsSpace: 3,
                        sections: [
                          PieChartSectionData(
                            value: occupied,
                            title: valueWithPercentage(occupied, pieTotal),
                            color: Colors.green,
                            radius: 55,
                            titleStyle: const TextStyle(
                              color: Color.fromARGB(255, 29, 28, 28),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          PieChartSectionData(
                            value: vacant,
                            title: valueWithPercentage(vacant, pieTotal),
                            color: Colors.orange,
                            radius: 55,
                            titleStyle: const TextStyle(
                              color: Color.fromARGB(255, 24, 24, 24),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "TOTAL",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          '$total',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text("Rooms", style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 20),

              /// ---------------- LEGEND (RIGHT SIDE) ----------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _LegendItem(
                    color: Colors.green,
                    text: "Occupied Rooms",
                  ),

                  const SizedBox(height: 8),

                  const _LegendItem(color: Colors.orange, text: "Vacant Rooms"),

                  const SizedBox(height: 20),

                  /// OUT OF ORDER & BLOCK ROOMS BADGE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Out of Orders - $outOfOrder",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 24, 23, 23),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Block Rooms - $blockRooms",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 24, 23, 23),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// ================= REVENUE TABLE =================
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
        future: revenueFuture,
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
            totalAmount += double.tryParse(row['amount'].toString()) ?? 0;
          }

          return Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(1.5),
            },
            children: [
              /// ================= HEADER =================
              TableRow(
                decoration: BoxDecoration(color: Colors.amber.shade100),
                children: const [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Account",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Amount (without tax)",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),

              /// ================= DATA ROWS =================
              ...data.map((row) {
                final amount = double.tryParse(row['amount'].toString()) ?? 0;

                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(row['account'].toString()),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(numberFormat.format(amount)),
                      ),
                    ),
                  ],
                );
              }),

              /// ================= TOTAL ROW =================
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
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        numberFormat.format(totalAmount),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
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

  Drawer _buildDrawer() {
    return Drawer(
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
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Go to Dashboard"),
          ),
          ListTile(
            leading: const Icon(Icons.summarize),
            title: const Text("Report"),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.arrow_right),
                  title: const Text("Debtor Outstanding report"),
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const Reportpage()),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.arrow_right),
                  title: const Text("Creditor Outstanding report"),
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreatorReportPage(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// =============== ROOM AVAILABILITY TABLE ==============

  // ---------- Helper to format first column values ----------
  String _formatRoomStatusLabel(String rawValue) {
    final value = rawValue
        .replaceAll(" ", "")
        .replaceAll("_", "")
        .toLowerCase();

    switch (value) {
      case "noofrooms":
        return "No. of Rooms";
      case "noofadults":
        return "No. of Adults";
      case "noofchildren":
        return "No. of Children";
      case "extrapax":
      case "extrapx":
      case "extrapay":
        return "Extra Pay";
      default:
        return rawValue;
    }
  }

  // ---------- Diagonal Header ----------
  Widget _diagonalHeader(String text) {
    return SizedBox(
      height: 70,
      child: Center(
        child: Transform.rotate(
          angle: -0.785398, // 45°
          child: Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  // ---------- Room Status Table ----------
  Widget _buildRoomStatusTable() {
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
        future: roomSummaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data"));
          }

          final data = snapshot.data!;

          return Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(0.9),
              2: FlexColumnWidth(1),
              3: FlexColumnWidth(1),
            },
            children: [
              // ---------- Header Row ----------
              TableRow(
                decoration: BoxDecoration(color: Colors.amber.shade100),
                children: [
                  SizedBox(
                    height: 70,
                    child: Center(
                      child: Text(
                        "Room Status",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  _diagonalHeader("Arrival"),
                  _diagonalHeader("Departure"),
                  _diagonalHeader("In-House"),
                ],
              ),

              // ---------- Data Rows ----------
              ...data.map((row) {
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        _formatRoomStatusLabel(row['roomStatus'].toString()),
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(row['arrival'].toString()),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(row['departure'].toString()),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(row['inHouse'].toString()),
                    ),
                  ],
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }

  // ============== ROOM SUMMARY CATEGORY WISE========

  Widget _buildRoomStatusCategoryTable() {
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
        future: roomSummaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data"));
          }

          final data = snapshot.data!;

          return Table(
            // border: TableBorder.all(color: Colors.grey.shade300),
            // columnWidths: const {
            //   0: FlexColumnWidth(0.9),
            //   1: FlexColumnWidth(1),
            //   2: FlexColumnWidth(0.9),
            //   3: FlexColumnWidth(1.2),
            // },
            // children: [
            //   // ---------- Header Row ----------
            //   TableRow(
            //     decoration: BoxDecoration(color: Colors.amber.shade100),
            //     children: [
            //       _headerCell("DELUXE"),
            //       _headerCell("OCEAN\nSUITE"),
            //       _headerCell("LUXURY\nSUITE"),
            //       _headerCell("PRESIDENTAL SUITE"),
            //     ],
            //   ),

            //   // ---------- Data Rows ----------
            //   ...data.map((row) {
            //     return TableRow(
            //       children: [
            //         _dataCell(row['deluxe'].toString()),
            //         _dataCell(row['oceanSuite'].toString()),
            //         _dataCell(row['luxurySuite'].toString()),
            //         _dataCell(row['presidentalSuite'].toString()),
            //       ],
            //     );
            //   }).toList(),
            // ],
            border: TableBorder.all(color: Colors.grey.shade300),
            children: [
              TableRow(
                decoration: BoxDecoration(color: Colors.amber.shade100),
                children: const [
                  _Header("DELUXE"),
                  _Header("OCEAN\nSUITE"),
                  _Header("LUXURY\nSUITE"),
                  _Header("PRESIDENTAL\nSUITE"),
                ],
              ),
              ...data.map((row) {
                return TableRow(
                  children: [
                    _Cell(row['deluxe'].toString()),
                    _Cell(row['oceanSuite'].toString()),
                    _Cell(row['luxurySuite'].toString()),
                    _Cell(row['presidentalSuite'].toString()),
                  ],
                );
              }),
            ],
          );
        },
      ),
    );
  }

  // ========== AGENT PERFORMANCE BAR GRAPH ==========

  // Widget _buildAgentPerformanceBarChart() {
  //   return Container(
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: const Color(0xffa8cbe3),
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [
  //         BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
  //       ],
  //     ),
  //     child: SizedBox(
  //       height: 280,
  //       child: BarChart(
  //         BarChartData(
  //           maxY: 60,
  //           alignment: BarChartAlignment.spaceAround,
  //           gridData: FlGridData(show: true),
  //           borderData: FlBorderData(show: false),

  //           titlesData: FlTitlesData(
  //             leftTitles: AxisTitles(
  //               sideTitles: SideTitles(showTitles: true, interval: 10),
  //             ),
  //             bottomTitles: AxisTitles(
  //               sideTitles: SideTitles(
  //                 showTitles: true,
  //                 getTitlesWidget: (value, meta) {
  //                   const labels = [
  //                     "Booking.com",
  //                     "FIT (F)",
  //                     "Aitken\nSpence",
  //                     "FIT (L)",
  //                     "Exotic\nHolidays",
  //                   ];
  //                   return Padding(
  //                     padding: const EdgeInsets.only(top: 8),
  //                     child: Text(
  //                       labels[value.toInt()],
  //                       textAlign: TextAlign.center,
  //                       style: const TextStyle(fontSize: 10),
  //                     ),
  //                   );
  //                 },
  //               ),
  //             ),
  //           ),

  //           barGroups: [
  //             _bar(0, 45, Colors.indigo),
  //             _bar(1, 32, Colors.blue),
  //             _bar(2, 28, Colors.teal),
  //             _bar(3, 18, Colors.cyan),
  //             _bar(4, 40, Colors.lightBlue),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // BarChartGroupData _bar(int x, double y, Color c) {
  //   return BarChartGroupData(
  //     x: x,
  //     barRods: [
  //       BarChartRodData(
  //         toY: y,
  //         color: c,
  //         width: 22,
  //         borderRadius: BorderRadius.circular(6),
  //       ),
  //     ],
  //   );
  // }

  // ============= FORCASTING REVENUE ===========

  Widget _buildRevenueForecastingTable() {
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
        future: revenueForcastingFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No forecast data"));
          }

          final data = snapshot.data!;
          double total = 0;

          for (var row in data) {
            total += (row['amount'] ?? 0).toDouble();
          }

          return Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1.5),
            },
            children: [
              /// HEADER
              TableRow(
                decoration: BoxDecoration(color: Colors.amber.shade100),
                children: const [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Month",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Revenue",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),

              /// DATA
              ...data.map((row) {
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(row['month'].toString()),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(numberFormat.format(row['amount'])),
                      ),
                    ),
                  ],
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

/// ================= LEGEND =================
class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

/// ================= HELPER WIDGETS =================
class _Header extends StatelessWidget {
  final String text;
  const _Header(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String text;
  const _Cell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Center(child: Text(text)),
    );
  }
}
