import 'package:flutter/material.dart';
import 'register.dart';
import 'home.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF6F2),
        fontFamily: 'Poppins',
      ),
      initialRoute: '/',  // default mulai dari register
      routes: {
        '/': (context) => const RegisterPage(),
        '/home': (context) {
          final args =
          ModalRoute.of(context)!.settings.arguments as RegistrationData;
          return HomePage(userName: args.name);
        },
      },
    ),
  );
}
