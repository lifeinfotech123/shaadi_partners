import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/category_data_screen/categorydata_screen.dart';

import '../../model/customer_vendor_email_phone.dart';
import '../../provider/customer_login_provider.dart';


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/customer_vendor_email_phone.dart';
import '../../provider/customer_login_provider.dart';

class VendorListScreen extends StatefulWidget {
  const VendorListScreen({super.key});

  @override
  State<VendorListScreen> createState() => _VendorListScreenState();
}

class _VendorListScreenState extends State<VendorListScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).fetchCustomerVendors();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendors'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: authProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : authProvider.errorMessage != null
          ? Center(child: Text(authProvider.errorMessage!))
          : authProvider.vendors?.data == null ||
          authProvider.vendors!.data!.isEmpty
          ? const Center(child: Text('No vendors found'))
          : Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: authProvider.vendors!.data!.length,
          itemBuilder: (context, index) {
            final vendor = authProvider.vendors!.data![index];
            return Card(
              elevation: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: (){

                        Get.to(CategoryScreen(categoryId: vendor.vid.toString()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                          image: DecorationImage(
                            image: NetworkImage(
                              'https://shaadipartners.com/uplode/${vendor.pic}',
                            ),
                            fit: BoxFit.cover,
                            onError: (exception, stackTrace) {
                              print('Error loading image: $exception');
                            },
                          ),
                        ),
                        child: vendor.pic == null
                            ? const Center(
                            child: Icon(Icons.person, size: 50))
                            : null,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            vendor.name ?? 'Unknown Vendor',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            vendor.email ?? 'No email',
                            style: const TextStyle(fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Phone: ${vendor.number ?? 'N/A'}',
                            style: const TextStyle(fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'District: ${vendor.districtName ?? 'N/A'}',
                            style: const TextStyle(fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (vendor.price != null &&
                              vendor.price!.isNotEmpty)
                            Text(
                              '₹${vendor.price}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.pinkAccent,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          authProvider.fetchCustomerVendors();
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}