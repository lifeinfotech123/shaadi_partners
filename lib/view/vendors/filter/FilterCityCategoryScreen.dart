import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/city_data.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../vendorDetail/VendorDetailScreen.dart';


class FilterCityCategoryPage extends StatefulWidget {
  const FilterCityCategoryPage({super.key});

  @override
  State<FilterCityCategoryPage> createState() => _FilterCityCategoryPageState();
}
class _FilterCityCategoryPageState extends State<FilterCityCategoryPage> {
  String? selectedCategory;
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
      provider.showCategoryData();
      provider.fetchCityData("1");
    });
  }

  void _applyFilter() {
    if (selectedCategory != null && selectedCity != null) {
      Provider.of<VendorRegistrationProvider>(context, listen: false)
          .filterCityAndCategory(context, selectedCity!, selectedCategory!);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select both category and city')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.keyboard_backspace, color: Colors.white),
        ),
        title: const Text(
          'Our Vendors',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.pinkAccent,
        elevation: 2,
      ),
      body: Column(
        children: [
          // Filter Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Dropdown
                Consumer<VendorRegistrationProvider>(
                  builder: (context, provider, child) {
                    if (provider.categoryData == null) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select Category',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      value: selectedCategory,
                      items: provider.categoryData!.data
                          ?.map((category) => DropdownMenuItem(
                        value: category.adminCid,
                        child: Text(category.adminCatname ?? ''),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                // City Dropdown
                Consumer<VendorRegistrationProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (provider.errorMessage != null &&
                        provider.errorMessage !=
                            'No vendors found in this category and location') {
                      return Text(
                        provider.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      );
                    }
                    return DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select City',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      value: selectedCity,
                      items: provider.cities.map<DropdownMenuItem<String>>((dynamic city) {
                        final CityData cityData = city as CityData;
                        return DropdownMenuItem<String>(
                          value: cityData.districtName,
                          child: Text(
                            cityData.districtName ?? 'Unknown',
                          ),
                        );
                      }).toList(),
                      onChanged: (String? newValue) async {
                        setState(() {
                          selectedCity = newValue;
                        });
                        final prefs = await SharedPreferences.getInstance();
                        prefs.setString("city", newValue!);
                      },
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Search Button
                MainAppButton(
                  text: "Search Vendor",
                  onPressed: _applyFilter,
                ),
              ],
            ),
          ),

          // Vendor List Section
          Expanded(
            child: Consumer<VendorRegistrationProvider>(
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
                      crossAxisCount: 2,
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 3 / 4,
                    ),
                    itemCount: provider.filteredData!.length,
                    itemBuilder: (context, index) {
                      final vendor = provider.filteredData![index];
                      return GestureDetector(
                        onTap: () {
                          Get.to(
                            VendorDetailScreen(vendorId: vendor.vid.toString()),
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
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 15),
                                child: CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Colors.white.withOpacity(0.3),
                                  backgroundImage: vendor.pic == null || vendor.pic!.isEmpty
                                      ? const AssetImage("assets/images/defaultimg.jpg")
                                  as ImageProvider<Object>
                                      : NetworkImage(
                                    "https://shaadipartners.com/uplode/${vendor.pic}",
                                  ),
                                  child: vendor.pic == null || vendor.pic!.isEmpty
                                      ? const Icon(
                                    Icons.image_not_supported,
                                    size: 40,
                                    color: Colors.grey,
                                  )
                                      : null,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                    Text(
                                      vendor.districtName ?? 'City',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.pinkAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                    Text(
                                      vendor.avgRating != null ? "${vendor.avgRating}★" : "No ratings yet",
                                      style: TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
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
          ),
        ],
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:get/get.dart';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:get/get.dart';

// class FilterCityCategoryPage extends StatefulWidget {
//   const FilterCityCategoryPage({super.key});
//
//   @override
//   State<FilterCityCategoryPage> createState() => _FilterCityCategoryPageState();
// }
//
// class _FilterCityCategoryPageState extends State<FilterCityCategoryPage> {
//   String? selectedCategory;
//   String? selectedCity;
//   List<Map<String, String>> savedVendors = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _loadSavedVendors();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
//       provider.showCategoryData();
//       provider.fetchCityData("1");
//     });
//   }
//
//   Future<void> _loadSavedVendors() async {
//     final prefs = await SharedPreferences.getInstance();
//     final String? vendorsJson = prefs.getString("vendors");
//
//     if (vendorsJson != null) {
//       setState(() {
//         savedVendors = List<Map<String, String>>.from(jsonDecode(vendorsJson));
//       });
//     }
//   }
//
//   Future<void> _saveVendor(String name, String district, String? image) async {
//     final prefs = await SharedPreferences.getInstance();
//     final vendor = {
//       "name": name,
//       "district": district,
//       "image": image ?? '',
//     };
//
//     setState(() {
//       savedVendors.add(vendor);
//     });
//
//     await prefs.setString("vendors", jsonEncode(savedVendors));
//   }
//
//   Future<void> _removeVendor(int index) async {
//     final prefs = await SharedPreferences.getInstance();
//
//     setState(() {
//       savedVendors.removeAt(index);
//     });
//
//     await prefs.setString("vendors", jsonEncode(savedVendors));
//   }
//
//   void _applyFilter() {
//     if (selectedCategory != null && selectedCity != null) {
//       Provider.of<VendorRegistrationProvider>(context, listen: false)
//           .filterCityAndCategory(context, selectedCity!, selectedCategory!);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please select both category and city')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: const Icon(Icons.keyboard_backspace, color: Colors.white),
//         ),
//         title: const Text(
//           'Our Vendors',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.pinkAccent,
//         elevation: 2,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Category Dropdown
//                 Consumer<VendorRegistrationProvider>(
//                   builder: (context, provider, child) {
//                     return DropdownButtonFormField<String>(
//                       decoration: InputDecoration(
//                         labelText: 'Select Category',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       value: selectedCategory,
//                       items: provider.categoryData?.data
//                           ?.map((category) => DropdownMenuItem(
//                         value: category.adminCid,
//                         child: Text(category.adminCatname ?? ''),
//                       ))
//                           .toList(),
//                       onChanged: (value) {
//                         setState(() {
//                           selectedCategory = value;
//                         });
//                       },
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//
//                 // City Dropdown
//                 Consumer<VendorRegistrationProvider>(
//                   builder: (context, provider, child) {
//                     return DropdownButtonFormField<String>(
//                       decoration: InputDecoration(
//                         labelText: 'Select City',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       value: selectedCity,
//                       items: provider.cities.map<DropdownMenuItem<String>>((dynamic city) {
//                         final CityData cityData = city as CityData;
//                         return DropdownMenuItem<String>(
//                           value: cityData.districtName,
//                           child: Text(cityData.districtName ?? 'Unknown'),
//                         );
//                       }).toList(),
//                       onChanged: (String? newValue) async {
//                         setState(() {
//                           selectedCity = newValue;
//                         });
//                         final prefs = await SharedPreferences.getInstance();
//                         prefs.setString("city", newValue!);
//                       },
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Search Button
//                 MainAppButton(
//                   text: "Search Vendor",
//                   onPressed: _applyFilter,
//                 ),
//
//                 // Display Saved Vendors
//                 if (savedVendors.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 16),
//                     child: Column(
//                       children: savedVendors.asMap().entries.map((entry) {
//                         int index = entry.key;
//                         Map<String, String> vendor = entry.value;
//                         return Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           child: ListTile(
//                             leading: CircleAvatar(
//                               backgroundImage: vendor["image"] == null || vendor["image"]!.isEmpty
//                                   ? const AssetImage("assets/images/defaultimg.jpg")
//                                   : NetworkImage("https://shaadipartners.com/uplode/${vendor["image"]}") as ImageProvider,
//                             ),
//                             title: Text(
//                               vendor["name"]!,
//                               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                             ),
//                             subtitle: Text(vendor["district"] ?? "Unknown District"),
//                             trailing: IconButton(
//                               onPressed: () => _removeVendor(index),
//                               icon: const Icon(Icons.close, color: Colors.red),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//
//           // Vendor List
//           Expanded(
//             child: Consumer<VendorRegistrationProvider>(
//               builder: (context, provider, child) {
//                 if (provider.filteredData == null || provider.filteredData!.isEmpty) {
//                   return const Center(child: Text('No vendors found'));
//                 }
//
//                 return GridView.builder(
//                   padding: const EdgeInsets.all(8),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                     childAspectRatio: 3 / 4,
//                   ),
//                   itemCount: provider.filteredData!.length,
//                   itemBuilder: (context, index) {
//                     final vendor = provider.filteredData![index];
//
//                     return GestureDetector(
//                       onTap: () async {
//                         await _saveVendor(vendor.name ?? 'Unknown Vendor', vendor.districtName ?? '', vendor.pic);
//                         Get.to(VendorDetailScreen(vendorId: vendor.vid.toString()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: CircleAvatar(
//                                 radius: 50,
//                                 backgroundImage: vendor.pic == null || vendor.pic!.isEmpty
//                                     ? const AssetImage("assets/images/defaultimg.jpg")
//                                     : NetworkImage("https://shaadipartners.com/uplode/${vendor.pic}") as ImageProvider,
//                               ),
//                             ),
//                             Text(
//                               vendor.name ?? 'Vendor Name',
//                               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             Text(
//                               vendor.districtName ?? 'City',
//                               style: const TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


