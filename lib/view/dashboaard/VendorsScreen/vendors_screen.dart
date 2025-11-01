import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;
import 'package:shadi_flutter_master/view/vendors/vendorDetail/VendorDetailScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/vendor_category_api.dart';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/vendor_registration_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
 // Import your provider here
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../category_data_screen/categorydata_screen.dart';

class VendorsScreen extends StatefulWidget {
  const VendorsScreen({super.key});

  @override
  State<VendorsScreen> createState() => _VendorsScreenState();
}


class _VendorsScreenState extends State<VendorsScreen> {


  @override
  void initState() {

    _loadSavedCity();
    // TODO: implement initState
    super.initState();
  }
  String savedCityName = "Unknown City";

  Future<void> _loadSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedCityName = prefs.getString('selectedCity') ?? "Unknown City";
    });
    // After loading the city, call the API methods

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: const Text(
          'Wedding Services',
          style: TextStyle(
            fontSize: 24,
            backgroundColor: Colors.pinkAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.categoryData == null) {
            provider.showCategoryData();
            return const Center(child: CircularProgressIndicator());
          } else if (provider.categoryData!.data == null ||
              provider.categoryData!.data!.isEmpty) {
            return const Center(child: Text('No categories found'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.categoryData!.data!.length,
            itemBuilder: (context, index) {
              final category = provider.categoryData!.data![index];
              // Generate a pastel color based on index
              final colors = [
                const Color(0xFFE6F0FF), // Light Blue
                const Color(0xFFFFE6E6), // Light Pink
                const Color(0xFFFFECE6), // Peach
                const Color(0xFFE6F3FF), // Another Light Blue
                const Color(0xFFF5E6FF), // Light Purple
                const Color(0xFFE6FFE6), // Light Green
              ];
              final color = colors[index % colors.length];

              return Container(
                height: 120,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: () {
                    Get.to(() => CategoryScreen(categoryId: category.adminCid.toString(),cityName: savedCityName,));
                    // Handle category selection
                  },
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                category.adminCatname ?? 'Unnamed Category',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                getCategoryDescription(category.adminCatname ?? ''),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black.withOpacity(0.6),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          ),
                          child: category.pic != null
                              ? Image.network(
                            "https://shaadipartners.com/admin/uplode/${category.pic}",
                            height: 160,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image_not_supported),
                          )
                              : const Icon(Icons.image_not_supported),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String getCategoryDescription(String categoryName) {
    final descriptions = {
      'Venues': 'Banquet Halls, Marriage Garden / Lawns',
      'Photographers': 'Wedding Photographers',
      'Makeup': 'Bridal Makeup, Family Makeup',
      'Pre Wedding Shoot': 'Pre Wedding Photographers',
      'Planning & Decor': 'Wedding Planners, Decorators',
      'Bridal Wear': 'Bridal Lehengas, Kanjeevaram / Silk Sarees',
      'Groom Wear': 'Sherwani, Wedding Suits',
    };
    return descriptions[categoryName] ?? '';
  }
}