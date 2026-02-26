
import 'package:evaluation/home.dart';
import 'package:evaluation/logout.dart';
import 'package:evaluation/meals.dart';
import 'package:evaluation/new.dart';
import 'package:evaluation/userpage.dart';
import 'package:flutter/material.dart';

class Bottomnavigation extends StatefulWidget {
  const Bottomnavigation({super.key});

  @override
  State<Bottomnavigation> createState() => _BottomnavigationState();
}

class _BottomnavigationState extends State<Bottomnavigation> {
  int selectedindex = 0;
  final List<Widget> pages = [
    Homescreen(),
    Logout(),
   Reg(),
  ];
  void itemtap(int index) {
    setState(() {
      selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
         BottomNavigationBarItem(icon: Icon(Icons.person),label: 'user'),
          
        ],
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.black,
        currentIndex: selectedindex,
        onTap: itemtap,
        showSelectedLabels: true,
      ),
    );
  }
}
