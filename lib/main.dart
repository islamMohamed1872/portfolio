import 'package:flutter/material.dart';
import 'package:portfolio/views/contact/contact_page.dart';
import 'dart:math' as math;
import 'dart:ui';

import 'package:portfolio/views/home/home_page.dart';
import 'package:portfolio/views/profile/profile_screen.dart';
import 'package:portfolio/views/projects/project_details_page.dart';
import 'package:portfolio/views/projects/projects_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islam\'s Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0E27),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/projects': (context) => const ProjectsPage(),
        '/contact': (context) => const ContactPage(),
      },
    );
  }
}
