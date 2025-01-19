import 'package:flutter/material.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_home_page/vendor_home_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_lead_page/vendor_lead_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_project_page/vendor_projects_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_review_pafe/vendor_review_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_stats_page/vendor_stats_page.dart';

import 'package:flutter/material.dart';
import 'dart:ui';

class VendorBottomNavigationBar extends StatefulWidget {
  const VendorBottomNavigationBar({super.key});

  @override
  State<VendorBottomNavigationBar> createState() => _VendorBottomNavigationBarState();
}

class _VendorBottomNavigationBarState extends State<VendorBottomNavigationBar> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _animationController;

  final List<Widget> _pages = [
    VendorHomePage(),
    VendorLeadPage(),
    VendorProjectsPage(),
    VendorReviewPage(),
    VendorStatsPage(),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _animationController.reset();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      extendBody: true,
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.shade100.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                  spreadRadius: 5,
                ),
              ],

               color: Colors.white
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
                child: BottomNavigationBar(
                  items: <BottomNavigationBarItem>[
                    _buildNavItem(Icons.home_rounded, 'Home', 0),
                    _buildNavItem(Icons.work_rounded, 'Leads', 1),
                    _buildNavItem(Icons.folder_rounded, 'Projects', 2),
                    _buildNavItem(Icons.star_rounded, 'Reviews', 3),
                    _buildNavItem(Icons.analytics_rounded, 'Stats', 4),
                  ],
                  currentIndex: _selectedIndex,
                  selectedItemColor: Colors.pink.shade400,
                  unselectedItemColor: Colors.grey.shade600,
                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    letterSpacing: 0.5,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  onTap: _onItemTapped,
                  selectedFontSize: 12,
                  unselectedFontSize: 11,
                  showSelectedLabels: true,
                  showUnselectedLabels: true,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    return BottomNavigationBarItem(
      icon: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _selectedIndex == index
                ? 1.0 + (_animationController.value * 0.2)
                : 1.0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _selectedIndex == index
                    ? Colors.pink.shade50
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: _selectedIndex == index ? 26 : 24,
              ),
            ),
          );
        },
      ),
      label: label,
    );
  }
}