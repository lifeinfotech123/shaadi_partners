import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/showPlanDataStepFour.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_lead_page/vendor_lead_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_project_page/vendor_projects_page.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_review_pafe/vendor_review_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/vendor_progressbar_indigator_model.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../../welcome_screen.dart';
import '../vendor_edit_profile.dart';

class VendorHomePage extends StatefulWidget {
  const VendorHomePage({Key? key}) : super(key: key);

  @override
  State<VendorHomePage> createState() => _VendorHomePageState();
}


class _VendorHomePageState extends State<VendorHomePage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorProgressBar();
      Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorLeads();
      Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorReviews();

    });

    // TODO: implement initState
    super.initState();
  }
  String completionText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.pink,
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () {
              CoolAlert.show(
                context: context,
                type: CoolAlertType.confirm, // Change to confirm type
                title: 'Logout',
                text: "Are you sure you want to logout?",
                confirmBtnText: "Yes, Logout",
                cancelBtnText: "Cancel",
                showCancelBtn: true, // Show cancel button
                backgroundColor: Colors.green.shade100,
                loopAnimation: true,
                onConfirmBtnTap: () async {
                  Provider.of<VendorRegistrationProvider>(context, listen: false).clearVendorData();
                  await clearVendorData();
                  await logout(context); // Call logout function
                },
              );
            },
            icon: Icon(Icons.power_settings_new, color: Colors.white),
          )
        ],

      ),
      // drawer: const VendorHomeScreenDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Profile Section
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (provider.getVendorProgressBar == null) {
                return const Center(child: Text("Failed to load data"));
              }

              return Center(child: _buildProfileSection(provider.getVendorProgressBar!));
            },
          ),
          const SizedBox(height: 24),

          // Quick Actions
          _buildQuickActions(),
          const SizedBox(height: 24),

          // Stats Card
          _buildStatsCard(),
          const SizedBox(height: 24),

          // Reviews Section

          const SizedBox(height: 24),

          // Upload Albums Section
          _buildUploadSection(),
          const SizedBox(height: 24),

          // Support Section
          _buildSupportSection(),
          const SizedBox(height: 24),

          // Membership Section
          _buildMembershipSection(),
          SizedBox(height: 100,),
        ],
      ),
    );
  }

  Widget _buildProfileSection(GetVendorProgressBar progress) {
    int filledFields = progress.filledFieldsCount ?? 0;
    int totalFields = progress.totalFields ?? 1;
    double completionPercentage = filledFields / totalFields;
    completionText = '${(completionPercentage * 100).toStringAsFixed(1)}%';

    return InkWell(
      onTap: (){
        Get.to(VendorEditProfile());
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade50, Colors.green.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile Completion',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: completionPercentage,
                backgroundColor: Colors.green.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green.shade400),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(completionPercentage * 100).toStringAsFixed(1)}% Completed',
                  style: TextStyle(
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    completionPercentage == 1.0 ? Icons.check_circle : Icons.info_outline,
                    size: 18,
                    color: Colors.green.shade700,
                  ),
                  label: Text(
                    completionPercentage == 1.0 ? 'Profile Complete' : 'Complete Profile',
                    style: TextStyle(color: Colors.green.shade700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionButton(
                onPressed: (){
                  Get.to(VendorProjectsPage());
                },
                icon: Icons.add_photo_alternate,
                label: 'Add Photos',
                color: Colors.blue,
              ),

              _buildActionButton(
                onPressed: (){
                  Get.to(VendorReviewPage());
                },
                icon: Icons.star,
                label: 'Reviews',
                color: Colors.amber,
              ),
              _buildActionButton(
                onPressed: (){
                  Get.to(VendorEditProfile());
                },
                icon: Icons.edit_road_rounded,
                label: 'Edit Profile',
                color: Colors.purple,
              ),

            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Material(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            child: Column(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.query_stats, color: Colors.blue.shade400),
                const SizedBox(width: 12),
                const Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FutureBuilder(
              future: Future.wait([
                Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorLeads(),
                Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorReviews(),
              ]),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text('Error loading data'));
                } else {
                  final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);

                  // Get total leads and reviews, ensuring 0 is displayed if empty
                  final int totalLeads = provider.totalLeads;
                  final int totalReviews = provider.totalReviews;

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Get.to(VendorLeadPage());
                          },
                          child: _StatItem(
                            value: '$totalLeads', // Ensures 0 is displayed if no leads
                            label: 'Leads',
                            sublabel: 'My Leads',
                          ),
                        ),
                      ),
                      Expanded(
                        child: _StatItem(
                          value: completionText,
                          label: 'Profile',
                          sublabel: 'Completion',
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Get.to(VendorReviewPage());
                          },
                          child: _StatItem(
                            value: '$totalReviews', // Ensures 0 is displayed if no reviews
                            label: 'Reviews',
                            sublabel: 'Total',
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }




  Widget _buildUploadSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade50, Colors.blue.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(Icons.photo_library, size: 48, color: Colors.blue.shade400),
          const SizedBox(height: 16),
          const Text(
            'Showcase Your Work',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Add more photos to your portfolio to attract clients',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Get.to(VendorProjectsPage());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.blue.shade400,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
            ),
            icon: const Icon(Icons.add_photo_alternate),
            label: const Text('Upload Photos'),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(Icons.headset_mic, size: 40, color: Colors.green.shade400),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Need Help?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('9415265155'),
                  const SizedBox(height: 4),
                  const Text(
                    'Our support team is here to help',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMembershipSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade50, Colors.purple.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.workspace_premium, color: Colors.purple),
              SizedBox(width: 8),
              Text(
                'Pro Membership',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Text(
          //   '₹144,000/year',
          //   style: TextStyle(
          //     fontSize: 24,
          //     fontWeight: FontWeight.bold,
          //     color: Colors.purple.shade700,
          //   ),
          // ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.to(ShowPlanDataStepFour());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade400,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Upgrade Now',style: TextStyle(color: Colors.white),),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> logout(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clear all saved data

    Get.offAll(() => WelcomeScreen()); // Navigate to login screen
  }

  Future<void> clearVendorData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('vendorID');
    await prefs.remove('vendorNAME');
    await prefs.remove('vendorEMAIL');
    await prefs.remove('vendorPHONENO');
    await prefs.clear();
  }



}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final String sublabel;

  const _StatItem({
    required this.value,
    required this.label,
    required this.sublabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          sublabel,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}