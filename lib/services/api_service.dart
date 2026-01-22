// lib/services/api_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  
  static String get baseUrl {
    if (kIsWeb) {
      // return "https://88ella.asia/hotel_app/api";
      // return "https://wijaya-gbh.com/hotel_app/api";
      return "http://localhost:8099/api";
    } else if (Platform.isAndroid) {
      // return "https://88ella.asia/hotel_app/api";
      // return "https://wijaya-gbh.com/hotel_app/api";
      return "http://10.0.2.2:8099/api";
    } else {
      // return "https://88ella.asia/hotel_app/api";
      // return "https://wijaya-gbh.com/hotel_app/api";
      return "http://localhost:8099/api";
    }
  }

  // ================= REGISTER =================
  static Future<String> registerUser(
    String name,
    String email,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/users/register');

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "userName": name,
        "userEmail": email,
        "userPassword": password,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return "User registered successfully!";
    } else {
      return "Failed to register: ${response.statusCode} - ${response.body}";
    }
  }

  // ================= GET USERS =================
  static Future<List<dynamic>> getUserRe() async {
    final url = Uri.parse('$baseUrl/users/getUserRegisterInfo');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "Failed to load users: ${response.statusCode} - ${response.body}",
      );
    }
  }

  // ================= LOGIN =================
  static Future<String> loginUser(String email, String password) async {
    final url = Uri.parse('$baseUrl/users/login');

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"userEmail": email, "userPassword": password}),
    );

    if (response.statusCode == 200) {
      return "success"; // "Login successful"
    } else if (response.statusCode == 401) {
      return "Invalid password";
    } else if (response.statusCode == 404) {
      return "User not found";
    } else {
      return "Login failed: ${response.statusCode} - ${response.body}";
    }
  }

  // ================= REVENUE =================
  static Future<List<dynamic>> getDailyRevenueSummary(String toDate) async {
    final uri = Uri.parse(
      "$baseUrl/getDailyRevenueSummary",
    ).replace(queryParameters: {"toDate": toDate});

    final response = await http.post(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "Failed to load revenue: ${response.statusCode} - ${response.body}",
      );
    }
  }

  static Future<List<dynamic>> getDebtorOutstanding(int type) async {
    final Uri url = Uri.parse(
      '$baseUrl/getDebtorOutstanding',
    ).replace(queryParameters: {'type': type.toString()});

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load debtor outstanding");
    }
  }

  static Future<List<dynamic>> getCreditorOutstanding(int type) async {
    final Uri url = Uri.parse(
      '$baseUrl/getCreditorOutstanding',
    ).replace(queryParameters: {'type': type.toString()});

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load creditor outstanding");
    }
  }


  /// 🔹 Get Room Occupancy for Pie Chart
  static Future<Map<String, dynamic>> getRoomOccupancy(String arrDate) async {
    final Uri url = Uri.parse(
      '$baseUrl/getRoomOccupancy',
    ).replace(queryParameters: {'arrDate': arrDate});

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception("Failed to load room occupancy data");
    }
  }

  static Future<List<dynamic>> getRoomStatus(String arrDate) async {
    final uri = Uri.parse(
      "$baseUrl/getRoomStatus",
    ).replace(queryParameters: {"arrDate": arrDate});

    final response = await http.post(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "Failed to load revenue: ${response.statusCode} - ${response.body}",
      );
    }
  } 

  static Future<Map<String, dynamic>> getCompanyDetails() async {
  final url = Uri.parse('$baseUrl/getCompanyDetails');

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);

    if (data.isNotEmpty) {
      return data[0] as Map<String, dynamic>; // ✅ first company
    } else {
      throw Exception("No company data found");
    }
  } else {
    throw Exception("Failed to load company data");
  }
}

static Future<List<dynamic>> getForecastedRevenue(int year, int month) async {
    final Uri url = Uri.parse(
      '$baseUrl/getForecastedRevenue',
    ).replace(
    queryParameters: {
      'year': year.toString(),
      'month': month.toString(),
    },
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
    return jsonDecode(response.body) as List<dynamic>;
  } else {
    throw Exception("Failed to load forecasted revenue");
  }
  }


  
}
