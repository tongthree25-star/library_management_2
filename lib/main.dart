import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'login_page.dart'; // Ensure this matches your filename exactly (lowercase is standard)

=======
import 'Login_page.dart'; // Ensure this matches your exact file name
>>>>>>> 5fae43d (Initial commit)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
<<<<<<< HEAD
      debugShowCheckedModeBanner: false,
      title: 'Siem Reap Library',
      theme: ThemeData(
        primaryColor: const Color(0xFF006080),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Use 'initialRoute' OR 'home', but not both. Routes are cleaner for multiple screens.
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        // '/register': (context) => const RegisterScreen(),
      },
=======
      title: 'Siem Reap Bannalay',
      debugShowCheckedModeBanner: false, // Removes the debug banner
      theme: ThemeData(
        primaryColor: const Color(0xFF1B4F6D),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
        fontFamily: 'Roboto', // Change this if you add a specific Khmer font
      ),
      home: const LoginPage(),
>>>>>>> 5fae43d (Initial commit)
    );
  }
}
