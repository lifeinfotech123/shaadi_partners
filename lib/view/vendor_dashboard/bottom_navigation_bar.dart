import 'package:flutter/material.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_home_page/vendor_home_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_lead_page/vendor_lead_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_project_page/vendor_projects_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_review_pafe/vendor_review_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_stats_page/vendor_stats_page.dart';
import 'dart:ui';
import '../dashboaard/HomePage/home_page.dart';
import '../dashboaard/ShadiGenies/shadi_gines.dart';


class VendorBottomNavigationBar extends StatefulWidget {
  const VendorBottomNavigationBar({super.key});

  @override
  State<VendorBottomNavigationBar> createState() => _VendorBottomNavigationBarState();
}

class _VendorBottomNavigationBarState extends State<VendorBottomNavigationBar> {
  int _selectedIndex = 3;

  final List<Widget> _pages = [
    const HomePage(),
     VendorLeadPage(),
    const VendorProjectsPage(),
    const VendorHomePage(),
    const VendorReviewPage(),
     // ShadiGenies(),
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
        children: _pages,
      ),
      extendBody: true,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 2,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              height: 85,
              child: BottomNavigationBar(
                items: [
                  _buildNavItem(Icons.home_rounded, 'Home', 0),
                  _buildNavItem(Icons.work_rounded, 'Leads', 1),
                  _buildNavItem(Icons.folder_rounded, 'Projects', 2),
                  _buildNavItem(Icons.dashboard_rounded, 'Dashboard', 3),
                  _buildNavItem(Icons.star_rounded, 'Reviews', 4),
                  // _buildNavItem(Icons.analytics_rounded, 'Genie Monkey', 5),
                ],
                currentIndex: _selectedIndex,
                selectedItemColor: const Color(0xFFE91E63),
                unselectedItemColor: Colors.grey.shade400,
                selectedLabelStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 11,
                  height: 1.5,
                ),
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.transparent,
                elevation: 0,
                onTap: _onItemTapped,
                showSelectedLabels: true,
                showUnselectedLabels: true,
              ),
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE91E63).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: isSelected ? 26 : 24,
              color: isSelected ? const Color(0xFFE91E63) : Colors.grey.shade400,
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
      label: label,
    );
  }
}
