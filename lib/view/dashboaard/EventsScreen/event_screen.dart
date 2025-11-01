import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/vendors/vendorDetail/VendorDetailScreen.dart';

import '../../../provider/vendor_registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false)
          .getVendorsAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        },
            icon: Icon(Icons.keyboard_backspace,color: Colors.white,)),
        title: const Text(
          'Our Vendors',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.pinkAccent,
        elevation: 2,
      ),
      body: Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.filteredData == null) {
                return const Center(child: Text('No data to display'));
              }
              if (provider.filteredData!.isEmpty) {
                return const Center(child: Text('No vendors found'));
              }
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Number of columns
                    crossAxisSpacing: 10.0, // Spacing between columns
                    mainAxisSpacing: 10.0, // Spacing between rows
                    childAspectRatio: 3 / 4, // Width to height ratio
                  ),
                  itemCount: provider.filteredData!.length,
                  itemBuilder: (context, index) {
                    final vendor = provider.filteredData![index];
                    return GestureDetector(
                      onTap: () {
                        Get.to(
                          VendorDetailScreen(vendorId: vendor.vid.toString(),),
                        );
                      },
                      child: Card(
                        color: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                            Padding(
                              padding: const EdgeInsets.only(top: 15),
                              child: CircleAvatar(
                                radius: 60,
                                backgroundColor: Colors.white.withOpacity(0.3),
                                backgroundImage: vendor.pic == null || vendor.pic!.isEmpty
                                    ? const AssetImage("assets/images/defaultimg.jpg") as ImageProvider<Object>
                                    : NetworkImage(
                                  "https://shaadipartners.com/uplode/${vendor.pic}",
                                ) as ImageProvider<Object>,
                                child: vendor.pic == null || vendor.pic!.isEmpty
                                    ? const Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                  color: Colors.grey,
                                )
                                    : null, // Avoid overlapping child when the image is loaded
                              ),
                            ),



                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    vendor.name ?? 'Vendor Name',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    maxLines: 1,
                                  ),
                                  const SizedBox(height: 4),

                                  const SizedBox(height: 4),
                                  Text(
                                    vendor.districtName ?? 'City',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.pinkAccent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                            ),
                          ],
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
