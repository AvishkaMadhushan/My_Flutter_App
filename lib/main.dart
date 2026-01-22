import 'package:flutter/material.dart';
import 'package:my_flutter_app/homePage.dart';
import 'package:my_flutter_app/services/api_service.dart';
import 'package:my_flutter_app/MenuBarPage.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const ExplorePage(),
      },
    );
  }
}

/// LOGIN SCREEN

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController userEmail = TextEditingController();
  final TextEditingController userPassword = TextEditingController();
  late Future<Map<String, dynamic>> companyDataFuture;

   @override
  void initState() {
    super.initState();
    _loadCompanyData();
  }

    void _loadCompanyData() {
    companyDataFuture = ApiService.getCompanyDetails();
  }

  bool isLoading = false;
  bool isPasswordVisible = false;

  Future<void> _handleLogin() async {
    String email = userEmail.text.trim();
    String password = userPassword.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      String result = await ApiService.loginUser(email, password);

      if (result == "success") {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(result)));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login_page_image_3.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          // Optional overlay for better readability
          color: Colors.white.withOpacity(0.2),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 110),
                    FutureBuilder<Map<String, dynamic>>(
                      future: companyDataFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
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

                    const SizedBox(height: 100),

                    TextField(
                      controller: userEmail,
                      decoration: InputDecoration(
                        labelText: "Username",
                        prefixIcon: const Icon(Icons.email),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: userPassword,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(
                              () => isPasswordVisible = !isPasswordVisible,
                            );
                          },
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            197,
                            233,
                            184,
                            68,
                          ), // Set your desired color here
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ), // optional: button height
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              15,
                            ), // optional: rounded corners
                          ),
                        ),
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors
                                    .white, // make spinner visible on colored button
                              )
                            : const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 110),

                    const Text(
                      "HOTEL-KEY",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    InkWell(
                      onTap: _openHotelKeyWebsite,
                      child: const Text(
                        "Hotelkey-pms",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color.fromARGB(255, 2, 10, 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openHotelKeyWebsite() async {
    final Uri url = Uri.parse('https://hotelkey-pms.com/');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }
}
