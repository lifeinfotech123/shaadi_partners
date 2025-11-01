import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../../vendors/vendorDetail/VendorDetailScreen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../../vendors/vendorDetail/VendorDetailScreen.dart';

class EInvites extends StatefulWidget {
  const EInvites({super.key});

  @override
  State<EInvites> createState() => _EInvitesState();
}

class _EInvitesState extends State<EInvites> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false)
          .getVendorsAll();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFF1493), Color(0xFFFF69B4)],
                  ),
                ),
              ),
              title: const Text(
                'Wedding Vendors',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              centerTitle: true,
            ),
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 28),
            ),
            actions: [

            ],
            backgroundColor: const Color(0xFFFF1493),
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Text(
                    'Find the perfect vendors for your special day',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _vendorListSection(),
          ),
        ],
      ),
    );
  }

  Widget _vendorListSection() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, vendorProvider, child) {
        if (vendorProvider.getAllVendors == null) {
          return Container(
            height: 300,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const CircularProgressIndicator(
                  color: Color(0xFFFF1493),
                  strokeWidth: 3,
                ),
                const SizedBox(height: 20),
                Text(
                  'Finding perfect vendors for you...',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        } else if (vendorProvider.getAllVendors!.data == null ||
            vendorProvider.getAllVendors!.data!.isEmpty) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              height: 400,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    LucideIcons.heart,
                    size: 100,
                    color: Color(0xFFFF69B4),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'No vendors available yet',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'We\'re working on bringing the best vendors to make your wedding perfect',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final vendors = vendorProvider.getAllVendors!.data!;
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              crossAxisSpacing: 16,
              mainAxisSpacing: 20,
            ),
            itemCount: vendors.length,
            itemBuilder: (context, index) {
              final vendor = vendors[index];
              return FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: Offset(0, 0.05 * (index % 2 == 0 ? 1 : 2)),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: Interval(
                        0.1 * (index / vendors.length),
                        0.7 + 0.3 * (index / vendors.length),
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                  ),
                  child: _buildVendorCard(vendor, context),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildVendorCard(vendor, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(
              () => VendorDetailScreen(vendorId: vendor.vid.toString()),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 500),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF1493).withOpacity(0.08),
              spreadRadius: 1,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFFFF1493).withOpacity(0.7),
                          const Color(0xFFFF69B4).withOpacity(0.7),
                        ],
                      ),
                    ),
                    child: Hero(
                      tag: 'vendor_${vendor.vid}',
                      child: CircleAvatar(
                        radius: 48,
                        backgroundColor: Colors.grey[100],
                        backgroundImage: vendor.pic?.isNotEmpty == true
                            ? NetworkImage(
                            "https://shaadipartners.com/uplode/${vendor.pic}")
                            : const AssetImage("assets/images/defaultimg.jpg")
                        as ImageProvider,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            LucideIcons.star,
                            color: Color(0xFFFFD700),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            vendor.avgRating ?? 'N/A',
                            style: const TextStyle(
                              color: Color(0xFF333333),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                vendor.name ?? 'Unknown Name',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Divider(
                color: Color(0xFFFFE6F2),
                thickness: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            // Container(
            //   width: double.infinity,
            //   margin: const EdgeInsets.symmetric(horizontal: 12),
            //   padding: const EdgeInsets.symmetric(vertical: 8),
            //   decoration: BoxDecoration(
            //     color: const Color(0xFFFF1493).withOpacity(0.1),
            //     borderRadius: BorderRadius.circular(12),
            //   ),
            //   child: const Text(
            //     'View Details',
            //     style: TextStyle(
            //       color: Color(0xFFFF1493),
            //       fontWeight: FontWeight.w600,
            //       fontSize: 14,
            //     ),
            //     textAlign: TextAlign.center,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}