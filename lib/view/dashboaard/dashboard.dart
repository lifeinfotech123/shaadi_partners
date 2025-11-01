
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../vendors/filter/FilterCityCategoryScreen.dart';
import '../vendors/vendor_phone_email_screen.dart';
import 'E-envites/e-ivites.dart';
import 'EventsScreen/event_screen.dart';
import 'HomePage/home_page.dart';
import 'ShadiGenies/shadi_gines.dart';
import 'VendorsScreen/vendors_screen.dart';

class ShadiDashBoard extends StatefulWidget {
  const ShadiDashBoard({super.key});

  @override
  State<ShadiDashBoard> createState() => _ShadiDashBoardState();
}

class _ShadiDashBoardState extends State<ShadiDashBoard> {
  int _selectedIndex = 0;

  final List<Widget> screens = [
    HomePage(),
    VendorsScreen(),
    EInvites(),
    // EventScreen(),
    // FilterCityCategoryPage(),
    VendorListScreen(),
    ShadiGenies(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 5,
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.mail_outline),
                activeIcon: Icon(Icons.home),
                label: 'Home',
                backgroundColor: Colors.white,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.category_outlined),
                activeIcon: Icon(Icons.category),
                label: 'Categories',
                backgroundColor: Colors.white,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.store_outlined),
                activeIcon: Icon(Icons.store),
                label: 'Vendors',
                backgroundColor: Colors.white,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.movie_filter),
                activeIcon: Icon(Icons.filter),
                label: 'Selected\n Vendor',
                backgroundColor: Colors.white,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.emoji_objects_outlined),
                activeIcon: Icon(Icons.emoji_objects),
                label: 'Ginie',
                backgroundColor: Colors.white,
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.pink,
            unselectedItemColor: Colors.grey,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            iconSize: 24,
            elevation: 0,
            backgroundColor: Colors.white,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}