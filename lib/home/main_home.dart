import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../widgets/ app_drawer.dart';
import 'profile_home.dart';
import 'skills_home.dart';
import 'news_home.dart';
import 'contact_home.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final List<Widget> pages = [
    const ProfilePage(),
    const SkillsPage(),
    const NewsPage(),
    const ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Portfolio"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(
        onSelect: (i) {
          setState(() => index = i);
        },
      ),
      extendBody: true,
      bottomNavigationBar: CurvedNavigationBar(
        index: index,
        color: Colors.pink,
        buttonBackgroundColor: Colors.pink,
        backgroundColor: Colors.transparent,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.person, color: Colors.white),
          Icon(Icons.terminal, color: Colors.white),
          Icon(Icons.newspaper, color: Colors.white),
          Icon(Icons.phone, color: Colors.white),
        ],
        onTap: (i) => setState(() => index = i),
      ),
      body: pages[index],
    );
  }
}