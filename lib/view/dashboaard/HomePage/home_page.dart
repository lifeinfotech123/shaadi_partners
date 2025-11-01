import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/dashboaard/ShadiGenies/shadi_gines.dart';
import 'package:shadi_flutter_master/view/drawer_screen/drawer_blog.dart';
import 'package:shadi_flutter_master/view/home_page_show_data.dart';
import 'package:shadi_flutter_master/view/trends_show_data.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_home_page/vendor_home_drawer.dart';
import 'package:shadi_flutter_master/widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import '../../../model/vendors_data_model.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../../../select_location.dart';
import '../../../tenstimonial_data_screen.dart';
import '../../policy_screen.dart';
import '../../popular_search_city.dart';
import '../../vendor_search screen.dart';
import '../../vendors/filter/FilterCategoryData.dart';
import '../../vendors/filter/FilterCityCategoryScreen.dart';
import '../../vendors/filter/FilterCityData.dart';
import '../../vendors/vendorDetail/VendorDetailScreen.dart';
import '../../category_data_screen/categorydata_screen.dart';
import '../../vendors/vendorDetail/vendors_screen.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final double defaultPadding = 16.0;
  final double sectionSpacing = 24.0;
  String savedCityName = "Lucknow";

  Future<void> _loadSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedCityName = prefs.getString('selectedCity') ?? "Lucknow";
    });
    // After loading the city, call the API methods
    _callApiMethods();
  }

  void _callApiMethods() {
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .showCategoryData();
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .getAllVendorsData(savedCityName);
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .fetchTrends();
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .fetchTrendsByCity();
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .fetchOurAmazingWork();
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .getLatestBlog();
    Provider.of<VendorRegistrationProvider>(context, listen: false).fetchTestimonial();
    // Provider.of<VendorRegistrationProvider>(context, listen: false).getDetailByVendorId();

  }
  late List<bool> _expandedList;
  @override
  void initState() {
    super.initState();
    final vendorProvider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    vendorProvider.fetchTestimonial().then((_) {
      setState(() {
        _expandedList = List.generate(
          vendorProvider.testimonial?.testimonials?.length ?? 0,
              (index) => false,
        );
      });
    });
    _loadSavedCity();
  }
  final String cityName = '';
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorRegistrationProvider>(context);
    return Scaffold(

      drawer: CustomDrawer(),
       key: _scaffoldKey,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: 10),
              _buildSearchVendor(context),
              SizedBox(height: 10),
              _filterSection(),
              SizedBox(height: sectionSpacing),
              _buildServiceCategories(),
              SizedBox(height: sectionSpacing),
              _buildPlanningToolsSection(),
              SizedBox(height: sectionSpacing),
              _buildBannerImage(),
              SizedBox(height: sectionSpacing),
              _buildVendorsSection(),
              SizedBox(height: defaultPadding),
              _buildShowMoreButton(),
              SizedBox(height: defaultPadding),

              //
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text('Latest Trend Category',style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 20,
                ),),
              ),
              _buildTrendsCategory(context),
              SizedBox(height: defaultPadding),
              Padding(
                padding: const EdgeInsets.only(left:20),
                child: Text('Popular Search City',style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),),
              ),
              _popularSearchVendor(),
              SizedBox(height: defaultPadding),
              Consumer<VendorRegistrationProvider>(
                builder: (context, provider, child) {
                  if (provider.amazingWork == null) {
                    return Center(child: CircularProgressIndicator());
                  }

                  return _ourAmazingWork();
                },
              ),
               Padding(
                 padding: const EdgeInsets.only(left:20),
                 child: Text('Latest Blog',style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                               ),),
               ),
              _latestBlog(),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text('Testimonial',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
              ),
              SizedBox(height:300,child: _testimonial()),

            ],
          ),
        ),
      ),
    );
  }


  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white,
            Colors.pink.shade50,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade100.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
            spreadRadius: 2,
          ),
        ],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Side: Logo and App Name
            Expanded(
              child: Row(
                children: [
                  // Animated Logo Button
                  IconButton(onPressed: (){
                    _scaffoldKey.currentState?.openDrawer();
                  }, icon: Icon(Icons.menu_sharp,color: Colors.black,)),
                  const SizedBox(width: 15),
                  // App Name and City
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Shaadi Partners',
                          style: TextStyle(
                            color: Colors.pink.shade700,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            shadows: [
                              Shadow(
                                color: Colors.pink.shade200.withOpacity(0.3),
                                offset: const Offset(0, 2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                        if (savedCityName.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: (){
                              Get.to(LocationSelectScreen());
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 16,
                                  color: Colors.pink.shade400,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  savedCityName,
                                  style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Hero(
                    tag: 'app_logo',
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // _scaffoldKey.currentState?.openDrawer();
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.pink.shade300.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.pink.shade100.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/playstore.jpg',
                              height: 45,
                              width: 45,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildServiceCategories() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.categoryData == null) {
          return Center(child: CircularProgressIndicator());
        }
        final categories = provider.categoryData?.data ?? [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: defaultPadding),
              child: Text(
                'Find Trusted Vendors',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.pink.withOpacity(0.10),
                    Colors.pink.withOpacity(0.05),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(16), // Rounded corners for the container
              ),
              padding: EdgeInsets.symmetric(vertical: 8), // Add vertical padding
              child: SizedBox(
                height: 130,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: defaultPadding),
                  physics: BouncingScrollPhysics(), // Smooth scrolling effect
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return Container(
                      margin: EdgeInsets.only(right: 12), // Add spacing between items
                      child: _buildCategoryItem(context, category),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  Widget _buildCategoryItem(BuildContext context, dynamic category) {
    return Container(
      width: 100,
      decoration: BoxDecoration(

      ),
      margin: EdgeInsets.only(right: 16),
      child: Column(
        children: [
          InkWell(
            onTap: () async {
              print("sdsdsds::::::" + category.adminCid);
              if (category.adminCid != null) {
                Get.to(() => CategoryScreen(categoryId: category.adminCid,cityName: savedCityName,));
                Provider.of<VendorRegistrationProvider>(context, listen: false).getDatabyCategory(category.adminCid,savedCityName);
              }
            },
            child: CircleAvatar(
              radius: 40, // Radius of the circular avatar
              backgroundColor: Colors.grey[100], // Background color if no image is provided
              backgroundImage: category.pic != null
                  ? NetworkImage(
                "https://shaadipartners.com/admin/uplode/${category.pic!}",
              )
                  : null,
              child: category.pic == null
                  ? Icon(Icons.image, size: 40, color: Colors.grey)
                  : null,
            ),
          ),
          SizedBox(height: 8),
          Text(
            category.adminCatname ?? "No Name",
            style: TextStyle(fontSize: 14),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

        ],
      ),
    );
  }





  Widget _buildPlanningToolsSection() {
    return Padding(
      padding: EdgeInsets.all(defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wedding Planning Tools',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildPlanningTool(
                  'Wedding Planing\nIn Your Budget',
                  'Let\'s get started',
                  Colors.green.shade50,
                  Icons.card_giftcard,
                      () {
                    Get.to(Get.to(ShadiGenies()));
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildPlanningTool(
                  'Your\nShortlisted vendors',
                  'Browse vendors',
                  Colors.blue.shade50,
                  Icons.store,
                      () {
                    Get.to(Get.to(FilterCityCategoryPage()));
                  },
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPlanningTool(
      String title,
      String subtitle,
      Color bgColor,
      IconData icon,
      VoidCallback onPress
      ) {
    return InkWell(
      onTap: onPress,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.pink),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: Colors.pink),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildBannerImage() {
    return InkWell(
      onTap: (){
        Get.to(ShadiGenies());
      },
      child: Container(

        height: 130,
        margin: EdgeInsets.symmetric(horizontal: defaultPadding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage('assets/images/Giene_image.jpg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildVendorsSection() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        }

        if (provider.vendorResponse == null ||
            provider.vendorResponse!.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.offline_bolt_outlined, size: 48, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  "No vendors found",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        final vendors = provider.vendorResponse!.data;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: defaultPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Vendors',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),

                ],
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 340,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: defaultPadding),
                itemCount: vendors!.length,
                itemBuilder: (context, index) => _buildVendorCard(vendors[index]),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildVendorCard(Vendor vendor) {
    return InkWell(
      onTap: () async {
        await Get.to(() => VendorDetailScreen(vendorId: vendor.vid.toString()));
        // Trigger refresh after returning to the previous screen
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .getDetailByVendorId(vendor.categoryId.toString());
      },
      child: Container(
        width: 280,
        margin: EdgeInsets.only(right: 16, bottom: 8, top: 4),
        child: Card(
          elevation: 3,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildVendorImage(vendor),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: _buildVendorInfo(vendor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVendorImage(dynamic vendor) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: Colors.grey[200],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: 'vendor-${vendor.vid}',
            child: vendor.pic != null && vendor.pic!.isNotEmpty
                ? Image.network(
              "https://shaadipartners.com/uplode/${vendor.pic}",
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[100],
                  child: Icon(
                    Icons.broken_image_rounded,
                    size: 40,
                    color: Colors.grey[400],
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                    strokeWidth: 2,
                  ),
                );
              },
            )
                : Container(
              color: Colors.grey[100],
              child: Icon(
                Icons.store_rounded,
                size: 40,
                color: Colors.grey[400],
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black87, Colors.black54],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '₹${vendor.price ?? 'N/A'}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black87,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildVendorInfo(dynamic vendor) {
    final hasRating = vendor.avgRating != null && vendor.avgRating != 'N/A';
    final rating = hasRating ? double.tryParse(vendor.avgRating ?? '0') ?? 0.0 : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                vendor.name ?? 'Unknown Vendor',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasRating)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.white),
                    SizedBox(width: 2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SizedBox(height: 8),
        Text(
          vendor.interests ?? 'No interests provided',
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
            height: 1.3,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 12),
        Divider(height: 1, thickness: 1, color: Colors.grey[200]),
        SizedBox(height: 12),
        if (vendor.email != null) _buildVendorContact(Icons.email_outlined, vendor.email!),
        SizedBox(height: 4),
        SizedBox(height: 12),

      ],
    );
  }

  Widget _buildVendorContact(IconData icon, String? text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text ?? 'N/A',
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }


  Widget _buildShowMoreButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: defaultPadding),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.pink),
          padding: EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          Get.to(VendorsScreen());
        },
        child: Center(
          child: Text(
            'Show More Vendors',
            style: TextStyle(
              color: Colors.pink,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrendsCategory(BuildContext context) {
    final trendProvider = Provider.of<VendorRegistrationProvider>(context);

    // Custom shimmer loading effect
    if (trendProvider.isLoading) {
      return Column(
        children: [

          SizedBox(
            height: 380,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: 3, // Show 3 shimmer items while loading
              itemBuilder: (context, index) {
                return Container(
                  width: 280,
                  margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    }

    // Enhanced error state
    if (trendProvider.apiResponse == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off_rounded, size: 56, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Unable to load trends',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                // Add refresh functionality here
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 380,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: trendProvider.apiResponse!.data.length,
        itemBuilder: (context, index) {
          final trend = trendProvider.apiResponse!.data[index];
          return Hero(
            tag: 'trend_${trend.id}',
            child: Material(
              child: Container(
                width: 350,
                margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                child: InkWell(
                  onTap: () {
                   Get.to(TrendsShowData(name: trend.name, decription: trend.details, img: trend.pic));

                    // Add navigation or detail view here
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Card(
                    elevation: 8,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Stack(
                            children: [
                              ShaderMask(
                                shaderCallback: (rect) {
                                  return LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.3),
                                    ],
                                  ).createShader(rect);
                                },
                                blendMode: BlendMode.darken,
                                child: Image.network(
                                  'https://shaadipartners.com/admin/uplode/${trend.pic}',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 220,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: double.infinity,
                                      height: 220,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(16),
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.image_not_supported_rounded,
                                            size: 48,
                                            color: Colors.grey[400],
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Image not available',
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                top: 12,
                                right: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        size: 14,
                                        color: Colors.blue[700],
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        trend.date.toLocal().toString().split(' ')[0],
                                        style: TextStyle(
                                          color: Colors.blue[700],
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trend.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 12),
                              const SizedBox(width: 4),
                              Text(
                                '${trend.details}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis, // This adds "..." at the end if the text overflows
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _popularSearchVendor() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.error != null) {
          return Center(child: Text(provider.error!));
        }

        if (provider.searchItems.isEmpty) {
          return const Center(child: Text('No items found'));
        }

        return SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: provider.searchItems.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, index) {
              final item = provider.searchItems[index];
              return InkWell(
                onTap: (){
                  // print(item.pid);
                  Get.to(() => CategoryScreen(categoryId:item.pid,cityName: savedCityName,));
                  // Get.to(PopularSearchCity(title: item.title, img: "https://shaadipartners.com/admin/uplode/"+item.pic,));
                },
                child: Container(
                  decoration: BoxDecoration(color: Colors.white),
                  width: 250,
                  margin: const EdgeInsets.only(right: 16),
                  child: Card(
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                          child: Image.network(
                            'https://shaadipartners.com/admin/uplode/${item.pic}',
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  height: 180,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.error),
                                ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _ourAmazingWork() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.amazingWork == null) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
            ),
          );
        }

        if (provider.amazingWork?.data == null || provider.amazingWork!.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.work_off_outlined, size: 48, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No Work Samples Available',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Our Amazing Work',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(
              height: 350, // Increased height for better presentation
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                scrollDirection: Axis.horizontal,
                itemCount: provider.amazingWork!.data!.length,
                itemBuilder: (context, index) {
                  var dataItem = provider.amazingWork!.data![index];
                  return Container(
                    width: 300,
                    margin: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: dataItem.pic != null
                            ? ShaderMask(
                              shaderCallback: (bounds) {
                                return const LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.center,
                                  colors: [Colors.black45, Colors.transparent],
                                ).createShader(bounds);
                              },
                              blendMode: BlendMode.darken,
                              child: Image.network(
                                "https://shaadipartners.com/admin/uplode/${dataItem.pic}",
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 150,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.error_outline, size: 40, color: Colors.grey),
                                  );
                                },
                              ),
                            )
                            : Container(
                          height: 180,
                          color: Colors.grey[200],
                          child: Icon(Icons.image_outlined, size: 50, color: Colors.grey[400]),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _latestBlog() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, blogProvider, child) {
        if (blogProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
            ),
          );
        }

        if (blogProvider.blogs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.article_outlined, size: 48, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No blogs available yet',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          height: 370,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.grey[50]!,
                Colors.white,
              ],
            ),
          ),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: blogProvider.blogs.length,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemBuilder: (context, index) {
              final blog = blogProvider.blogs[index];
              return Container(
                width: 300,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Card(
                  elevation: 2,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      // print(blog.bid);
                      // Get.to(VendorDetailScreen(vendorId: blog.bid));
                      // Handle blog tap

                      Get.to(HomePageShowData(blog: blog,));
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Image.network(
                                'https://shaadipartners.com/admin/uplode/${blog.pic}',
                                width: double.infinity,
                                height: 160,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 160,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(16),
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.image_outlined,
                                      size: 48,
                                      color: Colors.grey[400],
                                    ),
                                  );
                                },
                              ),
                            ),
                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.remove_red_eye_outlined,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Read More',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                blog.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  height: 1.3,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                blog.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: Colors.grey[600],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '5 min read',  // You can make this dynamic
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  int _selectedIndex = 0;

  Widget _filterSection() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [

          _buildFilterChip(
              1,
              'Vendor Search',
              Icons.location_city,
                  () {
                setState(() {
                  _selectedIndex = 3;
                });
                Get.to(() => FilterCityCategoryPage());
              }
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(int index, String label, IconData icon, VoidCallback onTap) {
    final isSelected = _selectedIndex == index;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue.shade50 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.pinkAccent : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.blue : Colors.grey.shade600,
            ),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.blue : Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchVendor(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const VendorSearchScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: Colors.grey[600],
            ),
            const SizedBox(width: 12),
            Text(
              'Search vendors...',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Color(0xFFEC407A), // Darker pink for icons
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF424242), // Dark grey for text
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        tileColor: Colors.transparent,
        hoverColor: Colors.pink.withOpacity(0.1),
        selectedTileColor: Colors.pink.withOpacity(0.15),
      ),
    );
  }


  Widget _testimonial() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, vendorProvider, child) {
        if (vendorProvider.testimonial == null ||
            vendorProvider.testimonial!.testimonials == null) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF536DFE)),
            ),
          );
        }

        final testimonials = vendorProvider.testimonial!.testimonials!;

        if (testimonials.isEmpty) {
          return const Center(
            child: Text(
              'No Reviews Yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          );
        }

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          itemCount: testimonials.length,
          itemBuilder: (context, index) {
            final item = testimonials[index];
            final isExpanded = _expandedList[index];

            return InkWell(
              onTap: () {
                Get.to(TestimonialScreen(
                  image: item.imageUrl.toString(),
                  name: item.name.toString(),
                  details: item.comment.toString(),
                ));
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      offset: const Offset(0, 8),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Section
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      child: Image.network(
                        "https://shaadipartners.com/admin/uplode/${item.imageUrl}",
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(
                                Icons.error_outline,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // Details Section
                    // Container(
                    //   padding: const EdgeInsets.all(24),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         item.name ?? 'Anonymous',
                    //         style: const TextStyle(
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.bold,
                    //         ),
                    //       ),
                    //       const SizedBox(height: 8),
                    //       Text(
                    //         isExpanded
                    //             ? item.comment ?? 'No comment provided'
                    //             : (item.comment?.length ?? 0) > 150
                    //             ? '${item.comment?.substring(0, 150)}...'
                    //             : item.comment ?? 'No comment provided',
                    //         style: const TextStyle(
                    //           fontSize: 16,
                    //           color: Colors.black87,
                    //           height: 1.6,
                    //         ),
                    //       ),
                    //       const SizedBox(height: 12),
                    //       if ((item.comment?.length ?? 0) > 150)
                    //         InkWell(
                    //           onTap: () {
                    //             setState(() {
                    //               _expandedList[index] = !isExpanded;
                    //             });
                    //           },
                    //           child: Text(
                    //             isExpanded ? 'Read Less' : 'Read More',
                    //             style: const TextStyle(
                    //               fontSize: 16,
                    //               fontWeight: FontWeight.bold,
                    //               color: Colors.blue,
                    //             ),
                    //           ),
                    //         ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}




