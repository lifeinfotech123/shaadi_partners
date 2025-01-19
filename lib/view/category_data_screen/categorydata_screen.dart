import 'dart:convert';
import 'package:http/http.dart'as http;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/vendor_registration_provider.dart';

import 'package:flutter/material.dart';
// class CategoryScreen extends StatefulWidget {
//   final String categoryId;
//
//   const CategoryScreen({Key? key, required this.categoryId}) : super(key: key);
//
//   @override
//   _CategoryScreenState createState() => _CategoryScreenState();
// }
//
// class _CategoryScreenState extends State<CategoryScreen> {
//   late Future<void> _dataFuture;
//
//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//     super.initState();
//     final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
//     _dataFuture = provider.getDatabyCategory(widget.categoryId);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<VendorRegistrationProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Vendors')),
//       body: FutureBuilder<void>(
//         future: _dataFuture,
//         builder: (context, snapshot) {
//           if (provider.isLoading) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           final vendors = provider.vendorData;
//           if (vendors.isEmpty) {
//             return Center(child: Text('No vendors found'));
//           }
//
//           return ListView.builder(
//             itemCount: vendors.length,
//             itemBuilder: (context, index) {
//               final vendor = vendors[index];
//               return ListTile(
//                 leading: vendor.pic != null
//                     ? CircleAvatar(
//                   backgroundImage: NetworkImage(
//                     "https://shaadipartners.com/admin/uplode/${vendor.pic!}",
//                   ),
//                 )
//                     : CircleAvatar(
//                   backgroundColor: Colors.grey[200],
//                   child: Icon(Icons.person, color: Colors.grey),
//                 ),
//                 title: Text(vendor.name ?? 'No Name'),
//                 subtitle: Text(vendor.districtName ?? ''),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

class CategoryScreen extends StatefulWidget {
  final String categoryId;

  const CategoryScreen({Key? key, required this.categoryId}) : super(key: key);

  @override
  _CategoryScreenState createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    // Remove setState and call _fetchData directly
    _fetchData();
  }

  void _fetchData() {
    // No need for WidgetsBinding here since we're not accessing context in initState
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .getDatabyCategory(widget.categoryId);
  }

  @override
  void didUpdateWidget(covariant CategoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoryId != widget.categoryId) {
      _fetchData();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vendors',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final vendorData = provider.filtercategoryData?.data;

          if (vendorData == null || vendorData.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.offline_bolt, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No vendors found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: ListView.builder(
              itemCount: vendorData.length,
              itemBuilder: (context, index) {
                final vendor = vendorData[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image Stack with Overlay and Rating
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(20),
                                ),
                                child: Hero(
                                  tag: 'vendor_${vendor.categoryId}',
                                  child: Image.network(
                                    "https://shaadipartners.com/uplode/${vendor.pic}",
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 200,
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.image_not_supported,
                                          size: 50,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              // Gradient Overlay
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 80,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.5),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              // Rating Badge
                              Positioned(
                                top: 12,
                                right: 12,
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
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        size: 16,
                                        color: Colors.amber,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${vendor.rating ?? 0.0}',
                                        style: const TextStyle(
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

                          // Content Section
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Vendor Name
                                Text(
                                  vendor.name.toString(),
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "Phone:" + vendor.number.toString(),
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontSize: 15,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),

                                // Location and Price Row
                                Row(
                                  children: [
                                    // Location
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.location_on_outlined,
                                            size: 16,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              vendor.districtName.toString(),
                                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                color: Colors.grey[600],
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Price Category
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '₹${vendor.price ?? "N/A"}',
                                        style: TextStyle(
                                          color: Colors.grey[800],
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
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
      ),
    );
  }
}

